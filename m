From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtkclient: init at 2.0.1-unstable-2025-09-26
Date: Mon, 08 Sep 2025 20:49:27 +0000
Message-ID: <432318.rc2331348995@nixpkgs.nixlore.dev>
In-Reply-To: <432318.rc2330159366@nixpkgs.nixlore.dev>
References: <432318@nixpkgs.nixlore.dev> <432318.rc2330159366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432318#discussion_r2331348995
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mt/mtkclient/package.nix b/pkgs/by-name/mt/mtkclient/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  build-system = [ python3Packages.setuptools ];
> +
> +  dependencies = with python3Packages; [
> +    colorama
> +    fusepy
> +    hatchling
> +    mock

Moved `hatchling` to `build-system` and dropped `setuptools` (which I think is the correct course of action?).

`mock` needs to stay at the moment, since it is listed in the dependencies and therefore gets checked by our build hooks. From peeking at the code it looks like it is even actively used in non-testing situations.
