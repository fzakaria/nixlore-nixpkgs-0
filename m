From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chartdb: init at 1.19.0
Date: Thu, 01 Jan 2026 18:03:03 +0000
Message-ID: <473469.rc2656524477@nixpkgs.nixlore.dev>
In-Reply-To: <473469.rc2654342701@nixpkgs.nixlore.dev>
References: <473469@nixpkgs.nixlore.dev> <473469.rc2654342701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473469#discussion_r2656524477
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chartdb/package.nix b/pkgs/by-name/ch/chartdb/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  fetchFromGitHub,
> +  nodejs_24,
> +}:
> +let
> +  name = "chartdb";
> +  version = "1.19.0"; # https://github.com/chartdb/chartdb/releases
> +in
> +buildNpmPackage {

https://github.com/NixOS/nixpkgs/pull/473469#discussion_r2656523247 from @Sigmanificient :

> `finalAttrs` should only be used for `version` here, `name`, `owner` & `repo` are better hardcoded (lot of nixpkgs conventions 😅)

I removed the `name` variable anyway indeed, but my question was : "could/should `let ... in` be used for `version`" ?

I find `let` variables cleaner than `finalAttrs` overlays, but there might be documentation I missed regarding the advantages or mandatory use of `finalAttrs` instead of `let` in nixpkgs
