From: "LuckShiba" <LuckShiba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/dms-greeter:_added_mango_and_miracle-wm_a?= =?utf-8?q?s_supported_compositor=E2=80=A6?=
Date: Fri, 08 May 2026 03:19:29 +0000
Message-ID: <517703.rc3206060995@nixpkgs.nixlore.dev>
In-Reply-To: <517703.patch.8c49060c4506@nixpkgs.nixlore.dev>
References: <517703@nixpkgs.nixlore.dev> <517703.patch.8c49060c4506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517703#discussion_r3206060995
X-GitHub-Login: LuckShiba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/dms-greeter.nix b/nixos/modules/services/display-managers/dms-greeter.nix
> @@ -41,7 +35,8 @@ let
>            "--cache-dir"
>            cacheDir
>            "--command"
> -          cfg.compositor.name
> +          lib.getExe

This parameter, although called "command", is not supposed to be the _actual_ command binary. Check the  [handler](https://github.com/AvengeMedia/DankMaterialShell/blob/1c01774fdef4f8d7bb3996bd837352492291ae77/quickshell/Modules/Greetd/assets/dms-greeter#L251). 

Are you sure this worked when you tested? `lib.getExe` returns the full path, so this parameter shouldn't technically work this way. 🤔 

I think that, without upstream changes in the script or patches, the old way is needed (I agree it would be better to pass the PATH instead, in the NixOS way, though).
