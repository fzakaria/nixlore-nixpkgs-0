From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: pre-seed QueueingSystemEnabled to prevent legacy mode
Date: Sat, 09 May 2026 19:25:49 +0000
Message-ID: <518449.rc3213775027@nixpkgs.nixlore.dev>
In-Reply-To: <518449.patch.b5882b17f9e8@nixpkgs.nixlore.dev>
References: <518449@nixpkgs.nixlore.dev> <518449.patch.b5882b17f9e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518449#discussion_r3213775027
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
> @@ -162,6 +162,18 @@
> [...]
> +  set `QueueingSystemEnabled = true` regardless of the upstream default.
> +  Users who rely on torrent queuing must now set it explicitly:
> +  ```nix
> +  {
> +    services.qbittorrent.serverConfig.BitTorrent.Session.QueueingSystemEnabled = true;
> +  }
> +  ```
> +

Spelling should consistently be "queueing" instead of "queuing" to match upstream.

I would also change the wording a bit. It currently reads like "NixOS is updating to follow upstream drift" instead of "This is a fix for a NixOS bug unintentionally inverting the default"

```suggestion
- `services.qbittorrent`: when `serverConfig` is non-empty, the module now
  pre-seeds `BitTorrent/Session/QueueingSystemEnabled = false` to match
  qBittorrent's documented default. Previously, writing any
  `serverConfig` caused qBittorrent to misclassify the install as an
  upgrade from a pre-4.3 version and inject the historical default
  (`true`), enabling torrent queueing silently. Users who currently have
  queueing enabled (whether intentionally or through the previous
  incorrect behavior) must set it explicitly to retain it after
  upgrading:
  ```nix
  {
    services.qbittorrent.serverConfig.BitTorrent.Session.QueueingSystemEnabled = true;
  }
  ```

```
