From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] verifyDesktopItemsHook: init
Date: Wed, 02 Sep 2026 05:05:26 +0000
Message-ID: <557684.rc3910878819@nixpkgs.nixlore.dev>
In-Reply-To: <557684.rc3894814548@nixpkgs.nixlore.dev>
References: <557684@nixpkgs.nixlore.dev> <557684.rc3894814548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557684#discussion_r3910878819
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

> I guess we could warn users if the loop never ran to relay that the hook useless?

Yeah, in that case a warning is fine I guess.
