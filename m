From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/qbittorrent: fix legacy default mode on declarative installs
Date: Sun, 10 May 2026 09:37:26 +0000
Message-ID: <518616.rc3214646438@nixpkgs.nixlore.dev>
In-Reply-To: <518616.r4259185424@nixpkgs.nixlore.dev>
References: <518616@nixpkgs.nixlore.dev> <518616.r4259185424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518616#discussion_r3214646438
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
> @@ -177,6 +177,8 @@
>  
>  - `services.crabfit` was removed because its upstream packages are unmaintained and insecure.
>  
> +- `services.qbittorrent`: when `serverConfig` is non-empty, the module now pre-seeds `BitTorrent/Session/QueueingSystemEnabled = false` to match qBittorrent's documented default. Previously, writing any `serverConfig` caused qBittorrent to misclassify the install as an upgrade from a pre-4.3 version and inject the historical default (`true`), enabling torrent queueing silently. Users who currently have queueing enabled (whether intentionally or through the previous incorrect behavior) must set `serverConfig.BitTorrent.Session.QueueingSystemEnabled = true` explicitly to retain it after upgrading.

```suggestion
- `services.qbittorrent`: when `serverConfig` is non-empty, the module now pre-seeds `BitTorrent/Session/QueueingSystemEnabled = false` to match qBittorrent's documented default. Previously, writing any `serverConfig` caused qBittorrent to misclassify the install as an upgrade from a pre-4.3 version and inject the historical default (`true`), enabling torrent queueing silently. Users of `serverConfig` that currently haven't set `QueueingSystemEnabled` must set `serverConfig.BitTorrent.Session.QueueingSystemEnabled = true` to retain the historical default after upgrading. Users that don't use `serverConfig` or have already set `QueueingSystemEnabled` are not impacted.
```
User of `serverConfig` that have already set `QueueingSystemEnabled` shouldn't need to change anything right?
