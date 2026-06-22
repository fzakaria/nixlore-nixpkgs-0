From: "LisaScheers" <LisaScheers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authentik: 2025.12.6 -> 2026.5.3
Date: Mon, 22 Jun 2026 02:46:49 +0000
Message-ID: <523484.rc3449542187@nixpkgs.nixlore.dev>
In-Reply-To: <523484.rc3449385999@nixpkgs.nixlore.dev>
References: <523484@nixpkgs.nixlore.dev> <523484.rc3449385999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523484#discussion_r3449542187
X-GitHub-Login: LisaScheers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/authentik/package.nix b/pkgs/by-name/au/authentik/package.nix
> @@ -593,10 +562,10 @@ let
> [...]
>      overrideModAttrs.postPatch = "";
>  
> -    vendorHash = "sha256-pdQg02f1K4nOhsnadoplQYOhEybqZxn+yDQRN5RNygM=";
> +    vendorHash = "sha256-EVDOZ4USaJoIBDB8mM4ZSBfsSc1d/NOm1Qv/hUJ+8f4=";
>  
>      postInstall = ''
> -      mv $out/bin/server $out/bin/authentik
> +      mv $out/bin/server $out/bin/authentik-server

The rename is needed because upstream now expects the Go server as `authentik-server`, while `worker`/`allinone` use the Rust `authentik` binary.

But to avoid breaking existing direct users of `authentik.proxy/bin/authentik`, I kept a compatibility symlink from `authentik` to `authentik-server` in the proxy output, and made sure the top-level `ak` wrapper puts the Rust worker path before the proxy path.
