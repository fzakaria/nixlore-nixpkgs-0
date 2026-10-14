From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lixPackageSets.lix_2_96.lix: init at 2.96.0
Date: Wed, 14 Oct 2026 08:33:22 +0000
Message-ID: <573707.rc4268509103@nixpkgs.nixlore.dev>
In-Reply-To: <573707.patch.aba0e6fc5026@nixpkgs.nixlore.dev>
References: <573707@nixpkgs.nixlore.dev> <573707.patch.aba0e6fc5026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573707#discussion_r4268509103
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/lix/common-lix.nix b/pkgs/tools/package-management/lix/common-lix.nix
> @@ -344,6 +393,7 @@ stdenv.mkDerivation (finalAttrs: {
>      (lib.mesonBool "enable-tests" true)
>      (lib.mesonBool "enable-docs" enableDocumentation)
>      (lib.mesonEnable "internal-api-docs" enableDocumentation)
> +    (lib.mesonEnable "mimalloc" useMimalloc)

This seems to break Lix 2.95.4 because the Meson option does not exist:

```
mesonConfigurePhase flags: --prefix=/nix/store/ivmzpiw9vgz2z428dfwxy4aq9n925jma-lix-2.95.4 --libdir=/nix/store/ivmzpiw9vgz2z428dfwxy4aq9n925jma-lix-2.95.4/lib --libexecdir=/nix>
The Meson build system
Version: 1.12.1
Source dir: /build/source
Build dir: /build/source/build
Build type: native build

meson.build:35:0: ERROR: Unknown option: "mimalloc".
```
