From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] Migrate to stestrCheckHook
Date: Wed, 05 Aug 2026 13:11:34 +0000
Message-ID: <549305.rc3720824695@nixpkgs.nixlore.dev>
In-Reply-To: <549305.patch.6d777c41e92b@nixpkgs.nixlore.dev>
References: <549305@nixpkgs.nixlore.dev> <549305.patch.6d777c41e92b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549305#discussion_r3720824695
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/os-client-config/default.nix b/pkgs/development/python-modules/os-client-config/default.nix
> @@ -42,18 +42,15 @@ buildPythonPackage rec {
> [...]
> -    runHook preCheck
> -
> -    stestr run
> -
> -    runHook postCheck
> -  '';
> +  disabledTests = [
> +    # assertItemsEqual removed since Python 3.12

Will be fixed with #549475
