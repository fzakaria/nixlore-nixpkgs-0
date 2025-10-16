From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] beets{,Packages}: rewrite / reform
Date: Thu, 16 Oct 2025 22:16:05 +0000
Message-ID: <452540.rc2437591341@nixpkgs.nixlore.dev>
In-Reply-To: <452540.patch.d871c165c52d@nixpkgs.nixlore.dev>
References: <452540@nixpkgs.nixlore.dev> <452540.patch.d871c165c52d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452540#discussion_r2437591341
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beets-alternatives/default.nix b/pkgs/development/python-modules/beets-alternatives/default.nix
> @@ -18,27 +32,33 @@ python3Packages.buildPythonApplication rec {
>      hash = "sha256-jGHRoBBXqJq0r/Gbp7gkuaEFPVMGE6cqQRi84AHTXxQ=";
>    };
>  
> -  nativeBuildInputs = [
> -    beets
> +  patches = [
> +    (fetchpatch {

```suggestion
    # Fixes build failure by ignoring DeprecationWarning during tests.
    (fetchpatch {
```
