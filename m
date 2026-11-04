From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] magnum: init magnum graphics engine and plugins
Date: Wed, 04 Nov 2026 14:04:45 +0000
Message-ID: <583190.rc4468501359@nixpkgs.nixlore.dev>
In-Reply-To: <583190.patch.489bebfa2605@nixpkgs.nixlore.dev>
References: <583190@nixpkgs.nixlore.dev> <583190.patch.489bebfa2605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583190#discussion_r4468501359
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/basis-universal/package.nix b/pkgs/by-name/ba/basis-universal/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "basis-universal";
> +  version = "2.50.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "BinomialLLC";
> +    repo = "basis_universal";
> +    tag = "v2_50";

```suggestion
    tag = "v${lib.strings.replaceString "." "_" (lib.versions.majorMinor finalAttrs.version)}";
```
