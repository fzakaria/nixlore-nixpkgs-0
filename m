From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python314Packages.fava: 1.30.7 -> 1.30.9
Date: Sun, 04 Jan 2026 12:36:02 +0000
Message-ID: <476644.rc2659633955@nixpkgs.nixlore.dev>
In-Reply-To: <476644.patch.465a1f69ff0e@nixpkgs.nixlore.dev>
References: <476644@nixpkgs.nixlore.dev> <476644.patch.465a1f69ff0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476644#discussion_r2659633955
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fava-portfolio-returns/default.nix b/pkgs/development/python-modules/fava-portfolio-returns/default.nix
> @@ -71,16 +70,10 @@ buildPythonPackage {
> [...]
>    # [1]: https://github.com/NixOS/nixpkgs/issues/255262
> -  preCheck = ''
> -    rm -rf src
> -  '';
> -
> -  pytestFlags = [
> -    "${placeholder "out"}"
> +  pytestFlagsArray = [

I don't see a reason to change to using the deprecated `pytestFlagsArray`.

https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2505.section.md?plain=1#L250

```suggestion
  pytestFlags = [
```
