From: "ony" <ony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amazon-ion: missing dependencies for c_ext module
Date: Sun, 16 Nov 2025 09:54:58 +0000
Message-ID: <461284.c3538474396@nixpkgs.nixlore.dev>
In-Reply-To: <461284@nixpkgs.nixlore.dev>
References: <461284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461284#issuecomment-3538474396
X-GitHub-Login: ony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While waiting for #461391 to be merged can use next overlay for 25.05:

```nix
final: prev:
{
  # https://nixos.org/manual/nixpkgs/stable/#how-to-override-a-python-package-for-all-python-versions-using-extensions
  pythonPackagesExtensions = prev.pythonPackagesExtensions ++ [
    (python-final: python-prev: {
      # Until https://github.com/NixOS/nixpkgs/pull/461391 merged/backported
      amazon-ion = python-prev.amazon-ion.overrideDerivation (oldAttrs: {
        patches = oldAttrs.patches ++ [
          # backport changes that adapt code to more strict compilers
          (final.fetchpatch2 {
            name = "46aebb0-Address-incompatible-pointer-errors.patch";
            url = "https://github.com/amazon-ion/ion-c/commit/46aebb0b650a4cf61425ef1a8e78e2443023e853.patch?full_index=1";
            hash = "sha256-5qzSbZV9Oe5soJzkyCtVtWejedLEjAz7yuVotATPmbs=";
            stripLen = 1;
            extraPrefix = "ion-c/";
          })
        ];

        CMAKE_FLAGS = "-DCMAKE_SKIP_BUILD_RPATH=ON";

        postPatch = oldAttrs.postPatch + ''

          # Ion C building is in _download_ion_c() which will try to remove sources and re-download
          substituteInPlace install.py \
            --replace-warn "isdir(_CURRENT_ION_C_DIR)" "False"
          substituteInPlace install.py \
            --replace-warn "check_call(['git'" "check_call(['true'"

          # Patch Ion-C version detection.
          # Parameters based on commit pointed from ion-python-0.13.0.
          #  10 commits from tag matching version in project file
          #  4 first hex digits of hash
          # https://github.com/amazon-ion/ion-c/compare/v1.1.2...6d4de4150fe162dde3fad55cefee8d3ec64fb974
          substituteInPlace ion-c/cmake/VersionHeader.cmake \
            --replace-warn 'set(IONC_FULL_VERSION "''${CMAKE_PROJECT_VERSION}")' \
                           'set(IONC_FULL_VERSION "v1.1.2-10-g6d4d")'
        '';

        nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [
          final.cmake
        ];

        dontUseCmakeConfigure = true; # CMake invoked by install.py

        pythonImportsCheck = oldAttrs.pythonImportsCheck ++ [
          "amazon.ion.ionc" # C extension module for speedup
        ];
      });
    })
  ];
}
```
