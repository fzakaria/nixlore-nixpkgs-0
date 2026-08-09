From: "indium114" <indium114@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_mindustry:_159.3_=E2=86=92_159.7?=
Date: Sun, 09 Aug 2026 19:21:49 +0000
Message-ID: <547447.rc3744950785@nixpkgs.nixlore.dev>
In-Reply-To: <547447.patch.065a68a116e8@nixpkgs.nixlore.dev>
References: <547447@nixpkgs.nixlore.dev> <547447.patch.065a68a116e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547447#discussion_r3744950785
X-GitHub-Login: indium114
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mindustry/package.nix b/pkgs/by-name/mi/mindustry/package.nix

```suggestion

    # force jnigen to use nixpkgs cc-wrapper
    substituteInPlace Arc/arc-core/build.gradle \
      --replace-fail "addLinux(x64, x86)" "addLinux(x64, x86)
      each({it.os == Linux}){ compilerPrefix = '${stdenv.cc}/bin/' }"
    substituteInPlace Arc/backends/backend-sdl/build.gradle \
      --replace-fail "addLinux(x64, x86){" "addLinux(x64, x86){
          compilerPrefix = '${stdenv.cc}/bin/'"
    substituteInPlace Arc/extensions/freetype/build.gradle \
      --replace-fail "addLinux(x64, x86)" "addLinux(x64, x86)
      each({it.os == Linux}){ compilerPrefix = '${stdenv.cc}/bin/' }"
    substituteInPlace Arc/extensions/filedialogs/build.gradle \
      --replace-fail "addLinux(x64, x86)" "addLinux(x64, x86)
      each({it.os == Linux}){ compilerPrefix = '${stdenv.cc}/bin/' }"

```

fixes the build issues
