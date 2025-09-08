From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taplo: add shell completions
Date: Mon, 08 Sep 2025 03:48:03 +0000
Message-ID: <441089.rc2329069743@nixpkgs.nixlore.dev>
In-Reply-To: <441089.patch.25bd0c856bc0@nixpkgs.nixlore.dev>
References: <441089@nixpkgs.nixlore.dev> <441089.patch.25bd0c856bc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441089#discussion_r2329069743
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/taplo/package.nix b/pkgs/by-name/ta/taplo/package.nix
> @@ -29,6 +31,13 @@ rustPlatform.buildRustPackage rec {
>  
>    buildFeatures = lib.optional withLsp "lsp";
>  
> +  postInstall = ''

```suggestion
  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
```
https://nixos.org/manual/nixpkgs/unstable/#installshellfiles-installshellcompletion-exampleusage-guarded
