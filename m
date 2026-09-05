From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/throttled: restart service when configuration changes
Date: Sat, 05 Sep 2026 16:16:04 +0000
Message-ID: <560031.rc3941220464@nixpkgs.nixlore.dev>
In-Reply-To: <560031.patch.2190f89631ae@nixpkgs.nixlore.dev>
References: <560031@nixpkgs.nixlore.dev> <560031.patch.2190f89631ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560031#discussion_r3941220464
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/throttled.nix b/nixos/modules/services/hardware/throttled.nix
> @@ -24,6 +24,7 @@ in
>      systemd.packages = [ pkgs.throttled ];
>      # The upstream package has this in Install, but that's not enough, see the NixOS manual
>      systemd.services.throttled.wantedBy = [ "multi-user.target" ];

nit:
```suggestion
    systemd.services.throttled = {
        wantedBy = [ "multi-user.target" ];
        ....
```
