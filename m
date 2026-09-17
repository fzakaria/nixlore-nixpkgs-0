From: "oynqr" <oynqr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ntfy: remove redundant user creation
Date: Thu, 17 Sep 2026 16:32:46 +0000
Message-ID: <492803.c5717865321@nixpkgs.nixlore.dev>
In-Reply-To: <492803@nixpkgs.nixlore.dev>
References: <492803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492803#issuecomment-5717865321
X-GitHub-Login: oynqr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just chiming in to report that this broke my spacebar heating workflow. I was using the following to allow nginx to access ntfy's Unix socket:
```nix
users.users.nginx.extraGroups = [ config.services.ntfy-sh.user ];
```

Worked around it by using:
```nix
systemd.services.ntfy-sh.serviceConfig.Group = "ntfy-sh-socket";
users.groups.ntfy-sh-socket.members = [ config.services.nginx.user ];
```
