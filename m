From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] all-packages: do not export lib functions from pkgs
Date: Wed, 29 Oct 2025 08:25:14 +0000
Message-ID: <455775.rc2472111296@nixpkgs.nixlore.dev>
In-Reply-To: <455775.rc2472074961@nixpkgs.nixlore.dev>
References: <455775@nixpkgs.nixlore.dev> <455775.rc2472074961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455775#discussion_r2472111296
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -111,8 +111,6 @@ with pkgs;
>    # marked with this.
>    inherit (lib) dontRecurseIntoAttrs;
>  
> -  stringsWithDeps = lib.stringsWithDeps;
> -

Hmm should we then remove all lib inherits from this file and use them directly like lib.removeAttrs so the aren't unexpectedly exposed?
