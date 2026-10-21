From: "guttermonk" <guttermonk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/luks: passphrase prompt can be painted before the keyboard is usable, silently losing the first keystrokes
Date: Wed, 21 Oct 2026 03:18:37 +0000
Message-ID: <576661.c6307172673@nixpkgs.nixlore.dev>
In-Reply-To: <576661@nixpkgs.nixlore.dev>
References: <576661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576661#issuecomment-6307172673
X-GitHub-Login: guttermonk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Filed upstream as systemd/systemd#44332 — that issue argues the ordering gap belongs in systemd (the password agent should not paint an interactive prompt before input is possible, and udev already computes `ID_INPUT_KEYBOARD`).

This request still stands on its own regardless of how that one goes: nixpkgs owns initrd generation, and right now a NixOS user's only remedy is hand-authoring a systemd unit plus a drop-in against a systemd-shipped unit.
