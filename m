From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.fints: 4.2.4 -> 5.0.0
Date: Thu, 26 Feb 2026 21:56:43 +0000
Message-ID: <478074.rc2861479897@nixpkgs.nixlore.dev>
In-Reply-To: <478074.rc2824253865@nixpkgs.nixlore.dev>
References: <478074@nixpkgs.nixlore.dev> <478074.rc2824253865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478074#discussion_r2861479897
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/pretix-banktool/package.nix b/pkgs/by-name/pr/pretix-banktool/package.nix
> @@ -4,7 +4,27 @@
>    fetchFromGitHub,
>  }:
>  
> -python3Packages.buildPythonApplication (finalAttrs: {
> +let
> +  fintsVersion = "4.2.4";
> +  packageOverrides = self: super: {
> +    fints = super.fints.overridePythonAttrs (_: {

n/m, probably would not work here without further modifications, because 5.0.0 needs `lxml`, while 4.2.4 does not.
