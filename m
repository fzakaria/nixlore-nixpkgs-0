From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bolt-launcher: 0.20.0 -> 0.20.6
Date: Sat, 27 Dec 2025 23:20:16 +0000
Message-ID: <466944.rc2649375731@nixpkgs.nixlore.dev>
In-Reply-To: <466944.patch.1ca4f521dd58@nixpkgs.nixlore.dev>
References: <466944@nixpkgs.nixlore.dev> <466944.patch.1ca4f521dd58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466944#discussion_r2649375731
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bolt-launcher/package.nix b/pkgs/by-name/bo/bolt-launcher/package.nix
> @@ -23,34 +23,38 @@
> [...]
>  }:
>  let
> -  cef = cef-binary.override {
> -    version = "126.2.18";
> -    gitRevision = "3647d39";
> -    chromiumVersion = "126.0.6478.183";
> +  cef = cef-binary.overrideAttrs (oldAttrs: {
> +    version = "141.0.7";

Do we need to revert the changes from https://github.com/NixOS/nixpkgs/pull/458774? I did some testing here and it worked fine without reverting for OSRS, I did not have time to try RS3 though.
