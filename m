From: "Ortley" <Ortley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ace-of-penguins: fix .desktop Exec path
Date: Mon, 19 Oct 2026 19:35:01 +0000
Message-ID: <574522.rc4317996015@nixpkgs.nixlore.dev>
In-Reply-To: <574522.rc4317645871@nixpkgs.nixlore.dev>
References: <574522@nixpkgs.nixlore.dev> <574522.rc4317645871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574522#discussion_r4317996015
X-GitHub-Login: Ortley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/ace-of-penguins/package.nix b/pkgs/by-name/ac/ace-of-penguins/package.nix
> @@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
>      let
>        generateItem = gameName: {
>          name = "ace-of-penguins-${gameName}";
> -        exec = "${placeholder "out"}/bin/${gameName}";
> +        exec = "@out@/bin/${gameName}";

Done, also removed the related substituteInPlace call (squashed so its not in git history)
