From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git-pages.services.default: add expiration support
Date: Thu, 10 Sep 2026 13:01:32 +0000
Message-ID: <559642.rc3979315859@nixpkgs.nixlore.dev>
In-Reply-To: <559642.patch.3ba9e2ceef0c@nixpkgs.nixlore.dev>
References: <559642@nixpkgs.nixlore.dev> <559642.patch.3ba9e2ceef0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559642#discussion_r3979315859
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-pages/service.nix b/pkgs/by-name/gi/git-pages/service.nix
> @@ -43,6 +67,21 @@ in
>        default = null;
>        type = lib.types.nullOr lib.types.str;
>      };
> +
> +    cleanupInterval = lib.mkOption {

There is a known issue with this feature.
Existing sites have no expiry record set before enabling `cleanupInterval` i.e. `git-pages.settings.features = ["expiration"]`, so once this is enabled, and if you try to expire an existing git-pages route eg. `<host>/some-path`, it will forbid setting the expiry with an error.

To bypass this, I used this script https://gist.github.com/phanirithvij/e1589b1ee2430895ed29b1384498be64. Ideally upstream fixes it at some point https://codeberg.org/git-pages/git-pages/pulls/259#issuecomment-22285324.
