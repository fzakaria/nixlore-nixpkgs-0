From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/smartd: harden, add nixos tests
Date: Wed, 23 Sep 2026 19:55:34 +0000
Message-ID: <550343.rc4086693724@nixpkgs.nixlore.dev>
In-Reply-To: <550343.patch.3589e37706a0@nixpkgs.nixlore.dev>
References: <550343@nixpkgs.nixlore.dev> <550343.patch.3589e37706a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550343#discussion_r4086693724
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/smartd.nix b/nixos/modules/services/monitoring/smartd.nix
> @@ -6,292 +6,366 @@
> [...]
> +          NoNewPrivileges = true;
> +          PrivateMounts = true;
> +          # X11 notifications might need to read /tmp/.X11-unix
> +          PrivateTmp = !nx.enable;
> +          ProtectClock = true;
> +          ProtectControlGroups = true;
> +          # X11 notifications might need to read someone's ~/.Xauthority
> +          ProtectHome = !nx.enable;

```suggestion
          ProtectHome = if nx.enable then "read-only" else true;
```
