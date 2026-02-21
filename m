From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/scrutiny: harden systemd service
Date: Sat, 21 Feb 2026 07:17:06 +0000
Message-ID: <490630.rc2835933598@nixpkgs.nixlore.dev>
In-Reply-To: <490630.patch.eb0e2e28a594@nixpkgs.nixlore.dev>
References: <490630@nixpkgs.nixlore.dev> <490630.patch.eb0e2e28a594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490630#discussion_r2835933598
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/scrutiny.nix b/nixos/modules/services/monitoring/scrutiny.nix

You could also add `PrivateDevices = true` and `RestrictSUIDSGID = true`. You could try `MemoryDenyWriteExecute = true` too. Pure Go binaries usually handle it fine, but if this one pulls in any cgo or does anything weird with mmap, it'll break.
