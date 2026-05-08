From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/qbittorrent: nonempty `serverConfig` silently triggers legacy default mode
Date: Fri, 08 May 2026 19:24:13 +0000
Message-ID: <516998.c4409227314@nixpkgs.nixlore.dev>
In-Reply-To: <516998@nixpkgs.nixlore.dev>
References: <516998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516998#issuecomment-4409227314
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good point about non-`serverConfig` users, I hadn't thought about that. But I think it could still work with something like this:
```nix
config = lib.mkIf (cfg.serverConfig != { }) {
  services.qbittorrent.serverConfig.BitTorrent.Session.QueueingSystemEnabled = lib.mkDefault false;
};
```
Up to you all if a doc fix is still preferable though. I'm happy to write a PR either way.
