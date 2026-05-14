From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dedupe-pylbfgs: fix tests
Date: Thu, 14 May 2026 21:43:52 +0000
Message-ID: <519894.rc3244456767@nixpkgs.nixlore.dev>
In-Reply-To: <519894.patch.bf36349072d8@nixpkgs.nixlore.dev>
References: <519894@nixpkgs.nixlore.dev> <519894.patch.bf36349072d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519894#discussion_r3244456767
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dedupe-pylbfgs/default.nix b/pkgs/development/python-modules/dedupe-pylbfgs/default.nix
> @@ -26,6 +26,10 @@ buildPythonPackage rec {
>      hash = "sha256-H416dgZQxyqsnhmlK5keW8cJWY6gea4mebVuP0IEVOU=";
>    };
>  
> +  patches = [
> +    ./tests-numpy-2.4.patch # https://github.com/dedupeio/pylbfgs/pull/52

```suggestion
    (fetchpatch2 {
      # Fix the tests for NumPy 2.4
      # https://github.com/dedupeio/pylbfgs/pull/52
      url = "https://github.com/dedupeio/pylbfgs/commit/51c7792313b1afe8600057876524361438360bc6.patch?full_index=1";
      hash = "<find when you build>";
    })
```
