From: "TheArcaneBrony" <TheArcaneBrony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] draupnir: remove usage of mkYarnPackage, modernize
Date: Mon, 24 Nov 2025 17:42:40 +0000
Message-ID: <463630.rc2557186646@nixpkgs.nixlore.dev>
In-Reply-To: <463630.patch.54c7fdceff7e@nixpkgs.nixlore.dev>
References: <463630@nixpkgs.nixlore.dev> <463630.patch.54c7fdceff7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463630#discussion_r2557186646
X-GitHub-Login: TheArcaneBrony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/draupnir/package.nix b/pkgs/by-name/dr/draupnir/package.nix
> @@ -118,8 +114,8 @@ mkYarnPackage rec {
>        A Synapse module is also available to apply the same rulesets the bot
>        uses across an entire homeserver.
>      '';
> -    license = licenses.afl3;
> -    maintainers = with maintainers; [ RorySys ];
> +    license = lib.licenses.afl3;

I wonder if I've been declaring this wrong, as Draupnir uses multiple licenses (namely, Apache2 due to being a descendant and for the most part re-write of Mjolnir).
Licensing has a... at least to me somewhat confusing history.
Also see: https://github.com/the-draupnir-project/Draupnir/tree/main/LICENSES
