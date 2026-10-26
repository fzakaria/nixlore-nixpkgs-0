From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unified-memory-framework: fix check phase
Date: Mon, 26 Oct 2026 20:54:26 +0000
Message-ID: <578908.rc4382356333@nixpkgs.nixlore.dev>
In-Reply-To: <578908.rc4372133674@nixpkgs.nixlore.dev>
References: <578908@nixpkgs.nixlore.dev> <578908.rc4372133674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578908#discussion_r4382356333
X-GitHub-Login: caniko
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

With the upstream fix merged I'd rather keep the fetchpatch, so it's easy to drop at the next release.
