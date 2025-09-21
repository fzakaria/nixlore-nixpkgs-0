From: "corps-fini" <corps-fini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/anubis: UNIX sockets disappear with multiple Anubis instances
Date: Sun, 21 Sep 2025 17:21:41 +0000
Message-ID: <444985.c3316134450@nixpkgs.nixlore.dev>
In-Reply-To: <444985@nixpkgs.nixlore.dev>
References: <444985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444985#issuecomment-3316134450
X-GitHub-Login: corps-fini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the meantime:
```nix
  systemd.services."<instance 1>".serviceConfig = {
    RuntimeDirectory = lib.mkForce "anubis-<instance 1>";
  };
  systemd.services."<instance 2>".serviceConfig = {
    RuntimeDirectory = lib.mkForce "anubis-<instance 2>";
  };
```
