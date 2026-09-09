From: "levonk" <levonk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deskflow: Refactor to add Darwin support
Date: Wed, 09 Sep 2026 11:42:33 +0000
Message-ID: <535029.c5601270675@nixpkgs.nixlore.dev>
In-Reply-To: <535029@nixpkgs.nixlore.dev>
References: <535029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535029#issuecomment-5601270675
X-GitHub-Login: levonk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shymega I've been working on a Nix flake for Deskflow (deskflow/deskflow#10140) and ran into the same `macdeployqt` failure you're hitting here. We solved it in our from-source derivation — sharing the specific fixes in case they help unblock this PR.

**`macdeployqt` not found:** CMake unconditionally checks for `macdeployqt` on macOS even with `BUILD_INSTALLER=OFF`. The binary is in `qt6.qtbase`'s `bin` directory. Adding it to `PATH` before configure fixes it:

```nix
preConfigure = lib.optionalString stdenv.hostPlatform.isDarwin ''
  export PATH="${qt6.qtbase}/bin:$PATH"
'';
```

**Conditional buildInputs:** The Linux-only deps (`libei`, `libportal`, `libx11`, `libxkbfile`, `libxinerama`, `libxi`, `libxrandr`, `libxtst`, `libxkbcommon`, `wayland`, `wayland-protocols`, `qt6.qtwayland`, `qt6.qtdeclarative`, `libsysprof-capture`, `lerc`, `gdk-pixbuf`, `libnotify`) need to be gated to Linux:

```nix
buildInputs = [
  qt6.qtbase
  qt6.qttools
  qt6.qttranslations
  openssl
  pugixml
  python3
]
++ lib.optionals stdenv.hostPlatform.isLinux [
  gtest
  libei
  libportal
  libx11
  libxkbfile
  libxinerama
  libxi
  libxrandr
  libxtst
  libxkbcommon
  gdk-pixbuf
  libnotify
  qt6.qtwayland
  qt6.qtdeclarative
  wayland
  wayland-protocols
  libsysprof-capture
  lerc
];
```

**Three `postPatch` substitutions needed on Darwin:**

1. Qt translation lookup — nixpkgs Qt6 ships translations in a separate `qttranslations` package:
```nix
substituteInPlace translations/CMakeLists.txt \
  --replace-fail 'PATHS ''${QT_ROOT_DIR} PATH_SUFFIXES "translations" "share/qt/translations"' 'PATHS "${qt6.qttranslations}/translations"'
```

2. Qt filesystem API — nixpkgs Qt6 disables the `cxx17_filesystem` feature, so `QFile::filesystemFileName()` is unavailable:
```nix
substituteInPlace src/lib/net/SecureUtils.cpp \
  --replace-fail "file.filesystemFileName()" "std::filesystem::path(file.fileName().toStdString())"
```

3. Static OpenSSL — the project requests static OpenSSL on macOS to avoid Apple's system OpenSSL, but nixpkgs OpenSSL is shared-only and we're not using the system OpenSSL anyway:
```nix
substituteInPlace src/lib/net/CMakeLists.txt \
  --replace-fail "set(OPENSSL_USE_STATIC_LIBS TRUE)" ""
```

**`qtWrapperArgs`** should also be gated to Linux (the Wayland platform plugin path doesn't exist on Darwin):
```nix
qtWrapperArgs = lib.optionals stdenv.hostPlatform.isLinux [
  "--set QT_QPA_PLATFORM_PLUGIN_PATH ${qt6.qtwayland}/${qt6.qtbase.qtPluginPrefix}/platforms"
];
```

**`meta.platforms`** can be widened to `lib.platforms.unix` once the above are in place.

Happy to help test or refine if useful.
