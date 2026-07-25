From: "ooonea" <ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] claude-desktop: init at 4.4212.0
Date: Sat, 25 Jul 2026 15:02:47 +0000
Message-ID: <537215.c5078966370@nixpkgs.nixlore.dev>
In-Reply-To: <537215@nixpkgs.nixlore.dev>
References: <537215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537215#issuecomment-5078966370
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cowork VM smoke test on the live install (x86_64-linux, GNOME Wayland): the session starts, the guest boots, the in-VM daemon comes up and a test task runs to completion. The spawned processes confirm the patched paths end-to-end — `virtiofsd` runs from the Nix store (`…-virtiofsd-1.13.3/bin/virtiofsd`) and QEMU loads `…-OVMF-…-fd/FV/OVMF_CODE.fd` via pflash, `accel=kvm`, no `/usr/…` fallback involved. GUI side (login, tray, MCP config pickup) all fine on 1.24012.9. Runtime LGTM.
