From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailcap: use new upstream source
Date: Mon, 02 Nov 2026 01:52:14 +0000
Message-ID: <581377.rc4438288460@nixpkgs.nixlore.dev>
In-Reply-To: <581377.patch.f3e7030994d4@nixpkgs.nixlore.dev>
References: <581377@nixpkgs.nixlore.dev> <581377.patch.f3e7030994d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581377#discussion_r4438288460
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mailcap/package.nix b/pkgs/by-name/ma/mailcap/package.nix
> @@ -17,9 +17,11 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> -  src = fetchurl {
> -    url = "https://releases.pagure.org/mailcap/mailcap-${finalAttrs.version}.tar.xz";
> -    hash = "sha256-mkAyIC/A0rCFj0GxZzianP5SrCTsKC5kebkHZTGd4RM=";
> +  src = fetchFromGitHub {
> +    owner = "InfrastructureServices";
> +    repo = "mailcap";
> +    rev = "r${lib.replaceString "." "-" finalAttrs.version}";

```suggestion
    tag = "r${lib.replaceString "." "-" finalAttrs.version}";
```
