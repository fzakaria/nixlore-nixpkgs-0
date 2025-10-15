From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pigpio: fix after cmake update
Date: Wed, 15 Oct 2025 09:58:33 +0000
Message-ID: <452193.rc2431934087@nixpkgs.nixlore.dev>
In-Reply-To: <452193.patch.00cf86e955ec@nixpkgs.nixlore.dev>
References: <452193@nixpkgs.nixlore.dev> <452193.patch.00cf86e955ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452193#discussion_r2431934087
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pigpio/package.nix b/pkgs/by-name/pi/pigpio/package.nix
> @@ -14,6 +14,10 @@ mkDerivation rec {
>    version = "79";
>    format = if buildPythonPackage == null then null else "setuptools";
>  
> +  cmakeFlags = [
> +    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"

```suggestion
    # https://github.com/NixOS/nixpkgs/issues/445447
    (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.5")
```
