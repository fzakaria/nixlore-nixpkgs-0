From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: pre-seed QueueingSystemEnabled to prevent legacy mode
Date: Sun, 10 May 2026 00:04:21 +0000
Message-ID: <518449.rc3214069123@nixpkgs.nixlore.dev>
In-Reply-To: <518449.patch.b5882b17f9e8@nixpkgs.nixlore.dev>
References: <518449@nixpkgs.nixlore.dev> <518449.patch.b5882b17f9e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518449#discussion_r3214069123
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
> @@ -162,6 +162,21 @@
> [...]
> +  version and inject the historical default (`true`), enabling torrent
> +  queueing silently. Users who currently have queueing enabled (whether
> +  intentionally or through the previous incorrect behavior) must set it
> +  explicitly to retain it after upgrading:
> +  ```nix
> +  {
> +    services.qbittorrent.serverConfig.BitTorrent.Session.QueueingSystemEnabled =
> +      true;

This should be one line, same as the CI failure below. A run of `nix fmt` would have caught this.

```suggestion
    services.qbittorrent.serverConfig.BitTorrent.Session.QueueingSystemEnabled = true;
```
