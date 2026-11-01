From: "ndenissov" <ndenissov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yandex-music: 5.63.1 -> 5.127.0
Date: Sun, 01 Nov 2026 09:26:09 +0000
Message-ID: <572202.rc4434903582@nixpkgs.nixlore.dev>
In-Reply-To: <572202.rc4432934157@nixpkgs.nixlore.dev>
References: <572202@nixpkgs.nixlore.dev> <572202.rc4432934157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572202#discussion_r4434903582
X-GitHub-Login: ndenissov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yandex-music/package.nix b/pkgs/by-name/ya/yandex-music/package.nix

Added a comment. If I understand correctly, inheriting `electron.meta.platforms` isn't suitable here because:
- **Linux:** The source is an `amd64` `.deb`. Since `app.asar` contains no native `.node` addons, it runs on `x86_64-linux` and `aarch64-linux` via the host electron. Other architectures in `electron.meta.platforms` (32-bit, RISC-V, MIPS, etc.) are unsupported.
- **Darwin:** Uses the official standalone `.dmg` with its own runtime, without relying on nixpkgs electron at all.
