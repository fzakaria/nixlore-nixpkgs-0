From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-initrd: add systemd.*.services.path to initrd store
Date: Sun, 14 Jun 2026 00:17:43 +0000
Message-ID: <462515.rc3408795420@nixpkgs.nixlore.dev>
In-Reply-To: <462515.patch.2e23af70a8e4@nixpkgs.nixlore.dev>
References: <462515@nixpkgs.nixlore.dev> <462515.patch.2e23af70a8e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462515#discussion_r3408795420
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
> @@ -637,6 +640,7 @@ in
>        ]
>        ++ jobScripts
>        ++ map (c: removeAttrs c [ "text" ]) (builtins.attrValues cfg.contents)
> +      ++ unitPaths

Let's add these to `initrdBin` rather than `storePaths`. That way only their `/bin` directories are added rather than the whole package (which can include huge amounts of waste like manpages).
