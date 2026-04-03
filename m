From: "mrshmllow" <mrshmllow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/modules/services/networking/netbird.nix: Unable to use NetBird SSH to NixOS clients
Date: Fri, 03 Apr 2026 09:14:28 +0000
Message-ID: <505846.c4182672099@nixpkgs.nixlore.dev>
In-Reply-To: <505846@nixpkgs.nixlore.dev>
References: <505846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505846#issuecomment-4182672099
X-GitHub-Login: mrshmllow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After doing some testing, the following will fix the issue:

```nix
systemd.services.${config.services.netbird.clients.default.service.name}.path = [ pkgs.shadow ];
```

As evidenced by https://github.com/netbirdio/netbird/blob/28fbf96b2ad00f7bf523c5cda2ca0b9480858e00/client/ssh/server/userswitching_unix.go#L78, the netbird client module needs login in its path, and this is a bug in the current module.
