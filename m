From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: force 90 days expiration
Date: Mon, 19 Jan 2026 16:48:26 +0000
Message-ID: <481094.rc2705517035@nixpkgs.nixlore.dev>
In-Reply-To: <481094.patch.5bf1a6f4c979@nixpkgs.nixlore.dev>
References: <481094@nixpkgs.nixlore.dev> <481094.patch.5bf1a6f4c979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481094#discussion_r2705517035
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-desktop/force-90-days-expiration.patch b/pkgs/by-name/si/signal-desktop/force-90-days-expiration.patch
> @@ -0,0 +1,28 @@
> [...]
> +--- a/ts/scripts/get-expire-time.node.ts
> ++++ b/ts/scripts/get-expire-time.node.ts
> +@@ -18,7 +18,7 @@ const buildCreation = unixTimestamp * 1000;
> + 
> + // NB: Build expirations are also determined via users' auto-update settings; see
> + // getExpirationTimestamp
> +-const validDuration = isNotUpdatable(version) ? DAY * 30 : DAY * 90;
> ++const validDuration = DAY * 90;

The build version doesn't have `adhoc` at the end, so is this part of the patch really necessary? (`isNotUpdatable` [checks for `adhoc`](https://github.com/signalapp/Signal-Desktop/blob/5528cd37c04286c290b66d9000adbfc0bfa7ba2c/ts/util/version.std.ts#L28-L31).)
