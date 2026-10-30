From: "staticdev" <staticdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aurral: 2.10.0 -> 2.12.0
Date: Fri, 30 Oct 2026 16:53:21 +0000
Message-ID: <580569.rc4426190441@nixpkgs.nixlore.dev>
In-Reply-To: <580569.rc4419382815@nixpkgs.nixlore.dev>
References: <580569@nixpkgs.nixlore.dev> <580569.rc4419382815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580569#discussion_r4426190441
X-GitHub-Login: staticdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/aurral/package.nix b/pkgs/by-name/au/aurral/package.nix
> @@ -1,11 +1,17 @@
>  {
>    lib,
> -  buildNpmPackage,
> +  stdenv,
> +  fetchPnpmDeps,
> +  pnpm_12,
> +  pnpmConfigHook,
> +  cloudflared,

Removed the module’s `SocketBindDeny`/`SocketBindAllow` restrictions so the share listener and cloudflared can use dynamically allocated ports. Added a regression check that opens additional TCP/UDP sockets inside Aurral’s service sandbox. Was needed so that NixOS service test passes.
