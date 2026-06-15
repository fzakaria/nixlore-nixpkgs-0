From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] foks: 0.1.7 -> 0.1.8; dedup
Date: Mon, 15 Jun 2026 07:05:31 +0000
Message-ID: <531897.rc3411576715@nixpkgs.nixlore.dev>
In-Reply-To: <531897.rc3411555138@nixpkgs.nixlore.dev>
References: <531897@nixpkgs.nixlore.dev> <531897.rc3411555138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531897#discussion_r3411576715
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foks/package.nix b/pkgs/by-name/fo/foks/package.nix
> @@ -3,16 +3,26 @@
> [...]
> +let
> +  client = !server;
> +  pname = if server then "foks-server" else "foks";
> +  subPackages = if server then [ "server/foks-server" ] else [ "client/foks" ];
> +in
>  buildGoModule (finalAttrs: {
> -  pname = "foks";
> +  inherit pname;

I did add a `passthru.server` to export it as an alias in all-packages.nix. May I know what the exact issue is with using a dynamic `pname`?
