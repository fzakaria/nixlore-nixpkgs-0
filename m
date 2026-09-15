From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/printers: collect provisioning into CUPS' `ExecStartPost`
Date: Tue, 15 Sep 2026 17:08:24 +0000
Message-ID: <558981.rc4018232586@nixpkgs.nixlore.dev>
In-Reply-To: <558981.patch.85e3dd1d485a@nixpkgs.nixlore.dev>
References: <558981@nixpkgs.nixlore.dev> <558981.patch.85e3dd1d485a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558981#discussion_r4018232586
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/printers.nix b/nixos/modules/hardware/printers.nix
> @@ -275,46 +269,9 @@ in
> [...]
> -        "cups.service"
> -        "ensure-printers.service"
> -      ];
> -      serviceConfig = {
> -        Type = "oneshot";
> -        RemainAfterExit = true;
> -      };
> -      path = with pkgs; [ cups ];

This isn't needed anymore?
I just don't understand why calling `lpadmin` in `postStart` works without specifying `path`.
