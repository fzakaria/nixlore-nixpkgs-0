From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/i3lock: drop special treatment of u2f support
Date: Wed, 13 May 2026 00:19:54 +0000
Message-ID: <519589.c4435896254@nixpkgs.nixlore.dev>
In-Reply-To: <519589@nixpkgs.nixlore.dev>
References: <519589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519589#issuecomment-4435896254
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i3lock needed setuid (see https://github.com/i3/i3lock/issues/198 and https://github.com/Yubico/yubico-pam/issues/113) because the pam module used to use a global folder under `/var/yubico/..` for storing u2f keys. Now the keys are stored in `~/.config/Yubico`, there is no reason for the setuid anymore.
