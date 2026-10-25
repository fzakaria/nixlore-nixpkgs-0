From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unified-memory-framework: fix check phase
Date: Sun, 25 Oct 2026 19:38:54 +0000
Message-ID: <578908.rc4372133674@nixpkgs.nixlore.dev>
In-Reply-To: <578908.patch.04bcf623a00a@nixpkgs.nixlore.dev>
References: <578908@nixpkgs.nixlore.dev> <578908.patch.04bcf623a00a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578908#discussion_r4372133674
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unified-memory-framework/package.nix b/pkgs/by-name/un/unified-memory-framework/package.nix
> @@ -84,6 +96,9 @@ stdenv.mkDerivation (finalAttrs: {
>        --replace-fail \
>          'set(UMF_LIBS umf_utils umf_ba umf_coarse $<BUILD_INTERFACE:''${UMF_HWLOC_NAME}>)' \
>          'set(UMF_LIBS umf_utils umf_ba umf_coarse ''${UMF_HWLOC_NAME})'
> +
> +    # ctest runs the IPC test scripts directly

This should do the same thing as the patch:
```
    for f in test/ipc_*.sh; do
      sed -i -e '/^#!\/bin\/bash$/d' -e '1i #!/bin/bash' "$f"
    done
```
