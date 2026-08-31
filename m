From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] verifyDesktopItemsHook: init
Date: Mon, 31 Aug 2026 13:20:29 +0000
Message-ID: <557684.rc3894814548@nixpkgs.nixlore.dev>
In-Reply-To: <557684.patch.c0606217fa3a@nixpkgs.nixlore.dev>
References: <557684@nixpkgs.nixlore.dev> <557684.patch.c0606217fa3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557684#discussion_r3894814548
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/verifyDesktopItemsHook/hook.sh b/pkgs/by-name/ve/verifyDesktopItemsHook/hook.sh
> @@ -0,0 +1,131 @@
> [...]
> +
> +verifyDesktopItemsHook() {
> +    runHook preVerifyDesktopItems
> +    echo "Executing verifyDesktopItemsPhase"
> +
> +    local failed=0 desktopFile key value cmd icon
> +
> +    for desktopFile in "${!outputBin}"/share/applications/*.desktop; do

Iirc `bash` will echo the pattern if no match is found. I know such situation is likely to be user error, but we still should make it easy for users to know somehow. 

A simple check such as `[ -e $desktopFile ]` or tell `bash` to bail with `shopt -c failglob` should work.
