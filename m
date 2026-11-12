From: "abkein" <abkein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] veusz: fix runtime
Date: Thu, 12 Nov 2026 07:18:06 +0000
Message-ID: <586342.rc4547464805@nixpkgs.nixlore.dev>
In-Reply-To: <586342.rc4542407586@nixpkgs.nixlore.dev>
References: <586342@nixpkgs.nixlore.dev> <586342.rc4542407586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586342#discussion_r4547464805
X-GitHub-Login: abkein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/veusz/package.nix b/pkgs/by-name/ve/veusz/package.nix
> @@ -1,30 +1,40 @@
> [...]
> -  nativeBuildInputs = [
> -    python3Packages.sip
> -    python3Packages.tomli
> +  build-system = with python3Packages; [ setuptools ];
> +
> +  nativeBuildInputs = with python3Packages; [
> +    copyDesktopItems
> +    sip

Agree
