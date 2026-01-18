From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] various: switch to finalAttrs pattern #1
Date: Sun, 18 Jan 2026 19:59:29 +0000
Message-ID: <481410.rc2702684697@nixpkgs.nixlore.dev>
In-Reply-To: <481410.r3675736589@nixpkgs.nixlore.dev>
References: <481410@nixpkgs.nixlore.dev> <481410.r3675736589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481410#discussion_r2702684697
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/acme/package.nix b/pkgs/by-name/ac/acme/package.nix
> @@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
>      sha256 = "1dzvip90yf1wg0fhfghn96dwrhg289d06b624px9a2wwy3vp5ryg";
>    };
>  
> -  sourceRoot = "${src.name}/src";
> +  sourceRoot = "${finalAttrs.src.name}/src";

The `sourceRoot` attribute references `finalAttrs.src.name`, but for fetchsvn sources, the `.name` attribute is not available in the resulting derivation after evaluation. This should be constructed using a different approach, likely with string interpolation based on known values.
```suggestion
  sourceRoot = "src";
```
