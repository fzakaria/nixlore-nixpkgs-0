From: "jeafleohj" <jeafleohj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex: 0.128.0 -> 0.130.0
Date: Sat, 09 May 2026 01:33:25 +0000
Message-ID: <517953.rc3212152692@nixpkgs.nixlore.dev>
In-Reply-To: <517953.rc3211519652@nixpkgs.nixlore.dev>
References: <517953@nixpkgs.nixlore.dev> <517953.rc3211519652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517953#discussion_r3212152692
X-GitHub-Login: jeafleohj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix

I originally hit the issue in #515153 when the bump only updated the hashes/version, similar to:

https://github.com/NixOS/nixpkgs/commit/af4cc8cfa00091e0652e37a9aa003362e2ad7689

At that point the Darwin build started failing locally with the ARM64 branch range linker error, which is why I added the Darwin-specific conditional there.

I recently tested macOS builds again with the following `postPatch` instead:

```nix
postPatch = ''
  # webrtc-sys asks rustc to link libwebrtc statically by default,
  # but nixpkgs provides libwebrtc as a shared library.
  # use LK_CUSTOM_WEBRTC to point to the packaged library and adjust linking
  # to use the shared library instead
  substituteInPlace $cargoDepsCopy/*/webrtc-sys-*/build.rs \
    --replace-fail "cargo:rustc-link-lib=static=webrtc" "cargo:rustc-link-lib=dylib=webrtc"

  substituteInPlace Cargo.toml \
    --replace-fail 'lto = "fat"' "" \
    --replace-fail 'codegen-units = 1' ""
'';
```

and it seems to compile fine now on Darwin as well.

So this might help reduce build times and possibly alleviate the current Hydra timeout situation for now. If the ARM64 branch issue shows up again in future bumps, I’ll likely revisit the workaround using `thin lto` instead.
