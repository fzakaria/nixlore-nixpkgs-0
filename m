From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.sing-box: use tun inbound for wireguard
Date: Sun, 01 Mar 2026 06:16:08 +0000
Message-ID: <495428.rc2868501914@nixpkgs.nixlore.dev>
In-Reply-To: <495428.patch.3601ad8920a5@nixpkgs.nixlore.dev>
References: <495428@nixpkgs.nixlore.dev> <495428.patch.3601ad8920a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495428#discussion_r2868501914
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/sing-box.nix b/nixos/tests/sing-box.nix
> @@ -336,12 +338,19 @@ in
>                      allowed_ips = [ "0.0.0.0/0" ];
>                    }
>                  ];
> -                system = true;

This seems to cause QUIC traffic to fail, so it's replaced by tun inbound as in other subtests.
