From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jsonargparse: cleanup, skip failing tests
Date: Tue, 10 Mar 2026 02:16:29 +0000
Message-ID: <497970.rc2908892735@nixpkgs.nixlore.dev>
In-Reply-To: <497970.patch.25362189134d@nixpkgs.nixlore.dev>
References: <497970@nixpkgs.nixlore.dev> <497970.patch.25362189134d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497970#discussion_r2908892735
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jsonargparse/default.nix b/pkgs/development/python-modules/jsonargparse/default.nix
> @@ -36,18 +46,18 @@ buildPythonPackage (finalAttrs: {
> [...]
> -    ];
> +  optional-dependencies = lib.fix (self: {
> +    all =
> +      self.argcomplete
> +      ++ self.fsspec
> +      ++ self.jsonnet
> +      ++ self.jsonschema
> +      ++ lib.omegaconf

nix-repl> python3Packages.jsonargparse.optional-dependencies
{
  all = «error: attribute 'omegaconf' missing»;
