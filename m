From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pnpmBuildHook: init and migrate some packages
Date: Sat, 06 Jun 2026 17:36:30 +0000
Message-ID: <487046.rc3367955229@nixpkgs.nixlore.dev>
In-Reply-To: <487046.patch.b4447260988b@nixpkgs.nixlore.dev>
References: <487046@nixpkgs.nixlore.dev> <487046.patch.b4447260988b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487046#discussion_r3367955229
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -735,7 +736,7 @@ rec {
>            # TODO(@Artturin:) substitutions should be inside the env attrset
>            # but users are likely passing non-substitution arguments through substitutions
>            # turn off __structuredAttrs to unbreak substituteAll
> -          __structuredAttrs = false;
> +          inherit __structuredAttrs;

I'd move the TODO comment to near `__structuredAttrs ? false`.
