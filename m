From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: prepare the removal of some patches
Date: Mon, 09 Feb 2026 23:09:33 +0000
Message-ID: <488523.rc2784982610@nixpkgs.nixlore.dev>
In-Reply-To: <488523.patch.b13891782fde@nixpkgs.nixlore.dev>
References: <488523@nixpkgs.nixlore.dev> <488523.patch.b13891782fde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488523#discussion_r2784982610
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/initrd-luks-empty-passphrase.nix b/nixos/tests/initrd-luks-empty-passphrase.nix
> @@ -30,7 +28,6 @@ in
>          # the new root device is /dev/vdb
>          # an empty 512MiB drive, containing no Nix store.
>          mountHostNixStore = true;
> -        fileSystems."/".autoFormat = lib.mkIf systemdStage1 true;

> This will allow us to drop systemd/0001-Start-device-units-for-uninitialised-encrypted-devic.patch

FWIW, I think the line being removed by this patch is really strange for upstream too. Obviously, we should not be the ones carrying the patch, but I think it should be strongly considered to submit the patch upstream. It's an incredibly strange udev rule they've got, and the use case described in the comment seems a little nonsensical.

(This comment is obviously not a blocker)
