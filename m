From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_pkgs/development/compilers/llvm:_add_replacemen?= =?utf-8?q?t_entrypoint_using_mak=E2=80=A6?=
Date: Mon, 01 Sep 2025 17:58:37 +0000
Message-ID: <436350.rc2314419656@nixpkgs.nixlore.dev>
In-Reply-To: <436350.patch.acd183d2efb2@nixpkgs.nixlore.dev>
References: <436350@nixpkgs.nixlore.dev> <436350.patch.acd183d2efb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436350#discussion_r2314419656
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
> @@ -62,6 +62,10 @@ stdenv.mkDerivation (finalAttrs: {
>          + lib.optionalString (lib.versionAtLeast release_version "14") ''
>            cp -r ${monorepoSrc}/cmake "$out"
>          ''
> +        # Needs "libcxx/utils/merge_archives.py"
> +        + lib.optionalString (lib.versions.major release_version == "13") ''
> +          cp -r ${monorepoSrc}/libcxx "$out"
> +        ''

Was this previously being injected by override or something? I’m not seeing it in this PR.

I’m dropping LLVM 12–17 this week, so I don’t think we need to spend time fixing existing issues with LLVM 13 (and it goes against making this zero rebuilds).
