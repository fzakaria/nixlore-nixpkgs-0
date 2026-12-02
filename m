From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/home-assistant:_enable_bluetooth_when_usi?= =?utf-8?q?ng_any_bluetooth_compo=E2=80=A6?=
Date: Wed, 02 Dec 2026 10:44:41 +0000
Message-ID: <596205.rc4768322217@nixpkgs.nixlore.dev>
In-Reply-To: <596205.rc4762574918@nixpkgs.nixlore.dev>
References: <596205@nixpkgs.nixlore.dev> <596205.rc4762574918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596205#discussion_r4768322217
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
> @@ -855,6 +855,8 @@ in
>        optionals (useComponent "homekit") [ 5353 ]
>      );
>  
> +    hardware.bluetooth.enable = mkIf (any useComponent componentsUsingBluetooth) true;

I don't see the point. It is not `mkDefault`, because it is clearly needed. Forcing it off makes sense to me, if you want to overrule that.
