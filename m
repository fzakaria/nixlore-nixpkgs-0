From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] systemd: drop most patches
Date: Wed, 25 Feb 2026 01:49:25 +0000
Message-ID: <488508.rc2850386046@nixpkgs.nixlore.dev>
In-Reply-To: <488508.rc2837917283@nixpkgs.nixlore.dev>
References: <488508@nixpkgs.nixlore.dev> <488508.rc2837917283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488508#discussion_r2850386046
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/0001-Start-device-units-for-uninitialised-encrypted-devic.patch b/pkgs/os-specific/linux/systemd/0001-Start-device-units-for-uninitialised-encrypted-devic.patch

It is worth noting that removing this patch breaks the ability to depend on open-yet-unformatted dm-crypt devices as systemd device units. i.e. If you were intending to `x-systemd.makefs` an open LUKS device, it will no longer work. This is a strange use case, since it's hard to imagine why you would have, at one point, formatted it with LUKS but not a file system / swap. But I guess it's technically a breaking change and should be documented as such.
