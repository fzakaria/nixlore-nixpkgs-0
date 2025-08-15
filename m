From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/console: start vconsole-setup service after local-fs.target
Date: Fri, 15 Aug 2025 09:49:03 +0000
Message-ID: <430883.c3191124258@nixpkgs.nixlore.dev>
In-Reply-To: <430883@nixpkgs.nixlore.dev>
References: <430883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430883#issuecomment-3191124258
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JohnRTitor I think you need to figure out `/etc/kbd/keymaps/i386/qwerty/us.map.gz` doesn't exist during boot. You could boot with `systemd.unit=emergency.target` (might need `systemd.wants=systemd-udevd.service` so that things like display and keyboard drivers can load) and use the emergency shell to look at `/etc/kbd/keymaps/i386/qwerty/us.map.gz` and see why it doesn't seem to exist.
