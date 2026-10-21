From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/polkit: `pkexec` refuses authentication for AD/LDAP users logged in via SSH (but logged in via TTY works!)
Date: Wed, 21 Oct 2026 12:14:58 +0000
Message-ID: <557335.c6315649242@nixpkgs.nixlore.dev>
In-Reply-To: <557335@nixpkgs.nixlore.dev>
References: <557335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/557335#issuecomment-6315649242
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, one problem is clear now. If the kernel used is old enough so that it does not support Pidfd, then  `polkit-agent-helper` will fail, without backup.

Edit: Yup, upgrading to a newer kernel fixes the pidfd error, but the session cookie issue persists.

Edit: And the second issue (cookie) is related to https://github.com/NixOS/nixpkgs/issues/18012, applying the fix from https://github.com/NixOS/nixpkgs/issues/18012#issuecomment-335350903 is sufficient to make it work
