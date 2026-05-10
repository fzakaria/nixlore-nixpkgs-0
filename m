From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: pre-seed QueueingSystemEnabled to prevent legacy mode
Date: Sun, 10 May 2026 00:10:39 +0000
Message-ID: <518449.rc3214073950@nixpkgs.nixlore.dev>
In-Reply-To: <518449.patch.b5882b17f9e8@nixpkgs.nixlore.dev>
References: <518449@nixpkgs.nixlore.dev> <518449.patch.b5882b17f9e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518449#discussion_r3214073950
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/qbittorrent.nix b/nixos/tests/qbittorrent.nix
> @@ -189,5 +203,40 @@
> [...]
> +          declarative.wait_for_unit("qbittorrent.service")
> +          nonempty_conf = declarative.succeed(
> +              "cat /var/lib/qBittorrent/qBittorrent/config/qBittorrent.conf"
> +          )
> +
> +          # The legacy-mode bug would have injected QueueingSystemEnabled=true.
> +          # The seeded mkDefault false must block that injection.
> +          assert "QueueingSystemEnabled=true" not in nonempty_conf, (

This is not doing a differential comparison. `empty_conf` is captured a few lines up but is never referenced again. This assertion is the same single-key check the previous version had.

To be clear, checking one key is not sufficient, and `QueueingSystemEnabled` shouldn't appear anywhere in a proper test.
