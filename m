From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] keeper-commander: init at 18.1.12
Date: Thu, 10 Dec 2026 06:57:57 +0000
Message-ID: <599253.rc4868640983@nixpkgs.nixlore.dev>
In-Reply-To: <599253.rc4859325374@nixpkgs.nixlore.dev>
References: <599253@nixpkgs.nixlore.dev> <599253.rc4859325374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599253#discussion_r4868640983
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210065757.L3AUZ-lBYw8XjEEk_RfXt-Q-gVSQkCuJC038vyMepl8@z>

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -9346,6 +9346,16 @@ self: super: with self; {
>  
>    keepalive = callPackage ../development/python-modules/keepalive { };
>  
> +  keeper-mlkem = callPackage ../development/python-modules/keeper-mlkem { };
> +
> +  keeper-pam-webrtc-rs = callPackage ../development/python-modules/keeper-pam-webrtc-rs {
> +    inherit (pkgs) zstd;
> +  };

Without the `inherit (pkgs)` the `zstd` derivation get's shadowed by `python3Packages.zstd`. `pkg-config` is unable to find the `zstd` when removing `inherit (pkgs)`.
