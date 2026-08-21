From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fail2ban: use systemd socket activation
Date: Fri, 21 Aug 2026 20:03:46 +0000
Message-ID: <554816.rc3833305750@nixpkgs.nixlore.dev>
In-Reply-To: <554816.rc3833173420@nixpkgs.nixlore.dev>
References: <554816@nixpkgs.nixlore.dev> <554816.rc3833173420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554816#discussion_r3833305750
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/fail2ban.nix b/nixos/modules/services/security/fail2ban.nix
> @@ -417,6 +413,7 @@ in
>          ProtectControlGroups = true;
>        };
>      };
> +    systemd.sockets.fail2ban.wantedBy = [ "fail2ban.service" ];

Since the fail2ban package provides the actual `fail2ban.socket`, which includes `WantedBy=sockets.target`, I thought I just had to enable it by setting some value (which in this case also ensures that `fail2ban.service` will not create its own socket).

After some testing I noticed that the merging logic does not add the two dependencies but rather overwrites the one provided by the package.
I will add `sockets.target` to the list.
