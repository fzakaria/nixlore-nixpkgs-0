From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boost191: init at 1.91.0
Date: Tue, 05 May 2026 21:27:42 +0000
Message-ID: <517008.rc3191678792@nixpkgs.nixlore.dev>
In-Reply-To: <517008.patch.424025f2dba9@nixpkgs.nixlore.dev>
References: <517008@nixpkgs.nixlore.dev> <517008.patch.424025f2dba9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517008#discussion_r3191678792
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boost/1.91.nix b/pkgs/development/libraries/boost/1.91.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +    src =
> +      let
> +        underVersion = builtins.replaceStrings [ "." ] [ "_" ] version;
> +      in
> +      fetchurl {
> +        urls = [
> +          "https://archives.boost.io/release/${version}/source/boost_${underVersion}.tar.bz2"

```suggestion
    src = fetchurl {
      urls = [
        "https://archives.boost.io/release/${version}/source/boost_${lib.replaceString "." "_" version}.tar.bz2"
```
we can shorten this
