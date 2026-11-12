From: "ooonea" <ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: enable libudev support in userspace
Date: Thu, 12 Nov 2026 07:37:33 +0000
Message-ID: <578121.c6817690542@nixpkgs.nixlore.dev>
In-Reply-To: <578121@nixpkgs.nixlore.dev>
References: <578121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578121#issuecomment-6817690542
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#586737 only fixes the image-building VM; it does not establish compatibility for other udev-less consumers. Reverting #578121 while that compatibility is unresolved would restore the previous package behavior, at the cost of the libudev-dependent auto-online/auto-replace support this change enabled.

I also checked the 2.4.4 import path. Default blkid discovery [calls zpool_disk_wait() after reading a valid label](https://github.com/openzfs/zfs/blob/zfs-2.4.4/lib/libzutil/os/linux/zutil_import_os.c#L172-L184). That uses the same readiness check, with a default 30-second timeout. Its return value is ignored here, so this establishes a possible import delay without udev metadata, not a demonstrated boot failure. Device-string refresh [also waits up to three seconds](https://github.com/openzfs/zfs/blob/zfs-2.4.4/lib/libzutil/os/linux/zutil_import_os.c#L716-L741); missing metadata is then cleared rather than returned as an import error.

The NixOS module [passes -d to import](https://github.com/NixOS/nixpkgs/blob/9adf8c343f0b10f21b8f42bece6eb6ff7a80e58f/nixos/modules/tasks/filesystems/zfs.nix#L79-L116). That selects directory scanning, whose entries [set rn_labelpaths=false](https://github.com/openzfs/zfs/blob/zfs-2.4.4/lib/libzutil/zutil_import.c#L1252-L1273), bypassing the first wait. This source distinction is not a guarantee for other boot configurations. I have not run additional boot tests.

The already-fixed [readiness macro bug](https://github.com/openzfs/zfs/commit/d72c4549082eea1745ed9ca7c3c4232fe38a8090) can cause timeouts even with udev running when a device has no links; fixing it still does not supply missing udev metadata. My earlier runtime evidence remains limited to the image-builder failure, patched image build and read-only import reported above.

AI-assisted: OpenAI Codex.
