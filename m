From: "skissue" <skissue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polkit: 126 -> 127
Date: Wed, 24 Dec 2025 17:37:29 +0000
Message-ID: <473068.c3690294280@nixpkgs.nixlore.dev>
In-Reply-To: <473068@nixpkgs.nixlore.dev>
References: <473068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473068#issuecomment-3690294280
X-GitHub-Login: skissue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those wanting to test this PR without rebuilding the universe, I'm currently using the following configuration in my flake:

```nix
  security.polkit.package = inputs.nixpkgs-473068.legacyPackages.${pkgs.stdenv.hostPlatform.system}.polkit;
  security.wrappers.polkit-agent-helper-1.enable = lib.mkForce false;
  systemd.sockets."polkit-agent-helper".wantedBy = [ "sockets.target" ];
```
