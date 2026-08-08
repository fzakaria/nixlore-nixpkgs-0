From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] kdePackages.kdenlive: add darwin support
Date: Sat, 08 Aug 2026 21:55:08 +0000
Message-ID: <550592.rc3741749904@nixpkgs.nixlore.dev>
In-Reply-To: <550592@nixpkgs.nixlore.dev>
References: <550592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550592#discussion_r3741749904
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/frameworks/kauth/default.nix b/pkgs/kde/frameworks/kauth/default.nix
> @@ -9,5 +11,11 @@ mkKdeDerivation {
>    # FIXME(later): discuss with upstream
>    patches = [ ./fix-paths.patch ];
>  
> +  excludeDependencies = lib.optionals stdenv.hostPlatform.isDarwin [
> +    "polkit-qt-1"

Maybe we should just make the auto-dep logic consider `availableOn` instead of copy-pasting this all over
