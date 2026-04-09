From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] avogadro2: 1.103.0 -> 2.0.0
Date: Thu, 09 Apr 2026 21:50:51 +0000
Message-ID: <508318.rc3060855401@nixpkgs.nixlore.dev>
In-Reply-To: <508318.patch.a55a785bbe85@nixpkgs.nixlore.dev>
References: <508318@nixpkgs.nixlore.dev> <508318.patch.a55a785bbe85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508318#discussion_r3060855401
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/chemistry/avogadrolibs/default.nix b/pkgs/development/libraries/science/chemistry/avogadrolibs/default.nix
> @@ -28,32 +28,32 @@ let
>    moleculesRepo = fetchFromGitHub {
>      owner = "OpenChemistry";
>      repo = "molecules";
> -    tag = "1.103.0";
> +    tag = "2.0.0";

I assume these tags always track the version of the main repo?

If so, I suggest moving these fetchers to `postUnpack` :
```
postUnpack = let
  moleculesRepo = fetchFromGitHub {
  ...
  tag = finalAttrs;
  ...
  };
  otherSources; 
 in ``
 ....
 ``
```
That way the version number does not need to be replicated multiple times.
(same would apply for `avogadro` package).
