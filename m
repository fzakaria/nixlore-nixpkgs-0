From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/home-assistant:_enable_bluetooth_when_usi?= =?utf-8?q?ng_any_bluetooth_compo=E2=80=A6?=
Date: Tue, 01 Dec 2026 23:35:08 +0000
Message-ID: <596205.rc4762574918@nixpkgs.nixlore.dev>
In-Reply-To: <596205.patch.a49d1301ed8a@nixpkgs.nixlore.dev>
References: <596205@nixpkgs.nixlore.dev> <596205.patch.a49d1301ed8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596205#discussion_r4762574918
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
> @@ -855,6 +855,8 @@ in
>        optionals (useComponent "homekit") [ 5353 ]
>      );
>  
> +    hardware.bluetooth.enable = mkIf (any useComponent componentsUsingBluetooth) true;

Maybe
```suggestion
    hardware.bluetooth.enable = mkIf (any useComponent componentsUsingBluetooth) mkDefault true;
```
