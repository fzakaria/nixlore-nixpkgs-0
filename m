From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314Packages.aiogram: fix build failure
Date: Fri, 02 Jan 2026 22:34:30 +0000
Message-ID: <476393.rc2658491262@nixpkgs.nixlore.dev>
In-Reply-To: <476393.patch.b87e7a33aa9b@nixpkgs.nixlore.dev>
References: <476393@nixpkgs.nixlore.dev> <476393.patch.b87e7a33aa9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476393#discussion_r2658491262
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiogram/default.nix b/pkgs/development/python-modules/aiogram/default.nix
> @@ -76,6 +76,11 @@ buildPythonPackage rec {
>    ]
>    ++ lib.concatAttrValues optional-dependencies;
>  
> +  pytestFlags = [
> +    # DeprecationWarning: 'asyncio.get_event_loop_policy' is deprecated and slate...
> +    "-Wignore::DeprecationWarning"

Could you get it work with a patch similar to this one?
- https://codeberg.org/plotski/aiobtclientrpc/commit/1328e281d28f17c9b2c092539b4ab7402f1082b3.patch

It replaces `get_event_loop_policy()` completely
