From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs: add libudev so that ZED can perform its auto-online role
Date: Tue, 03 Nov 2026 23:52:23 +0000
Message-ID: <570873.rc4461864121@nixpkgs.nixlore.dev>
In-Reply-To: <570873.patch.eb9a1e56e011@nixpkgs.nixlore.dev>
References: <570873@nixpkgs.nixlore.dev> <570873.patch.eb9a1e56e011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570873#discussion_r4461864121
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/generic.nix b/pkgs/os-specific/linux/zfs/generic.nix
> @@ -180,6 +180,7 @@ let
>            attr
>            libtirpc
>            pam
> +          systemdMinimal

This should be `udev`, not `systemdMinimal`. A) When something actually just needs `libudev`, it's best to use the `udev` package because that conditionally selects other implementations depending on the nixpkgs config, and B) Even if it needs specifically systemd's implementation, when something just needs systemd's `libsystemd` or `libudev` and not anything else, it should use `systemdLibs`.
