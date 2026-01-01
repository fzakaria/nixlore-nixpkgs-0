From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chartdb: init at 1.19.0
Date: Thu, 01 Jan 2026 18:13:42 +0000
Message-ID: <473469.rc2656531123@nixpkgs.nixlore.dev>
In-Reply-To: <473469.rc2654342701@nixpkgs.nixlore.dev>
References: <473469@nixpkgs.nixlore.dev> <473469.rc2654342701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473469#discussion_r2656531123
X-GitHub-Login: Sigmanificient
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

yup, the goal of `finalAttrs` is to bring full overid-ability such that i can do:
```
my-pkg.overrideAttrs (prev: {
  version = "new-version";
  src = fetchNewSources { ... };
})
```
and this alone care to change the `meta.changelog` which uses `finalAttrs.version` (for instance, this is just an example)
