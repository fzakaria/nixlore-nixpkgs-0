From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Reinstate boot counting
Date: Tue, 23 Dec 2025 15:12:44 +0000
Message-ID: <447173.c3686982150@nixpkgs.nixlore.dev>
In-Reply-To: <447173@nixpkgs.nixlore.dev>
References: <447173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447173#issuecomment-3686982150
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks like a bug in systemd, the boot entry has counters `0-3`, which should cause systemd to refuse booting it, but instead the entry is still booted and the counter is changed to `0-4`.
This is not at all what is described in the spec (https://systemd.io/AUTOMATIC_BOOT_ASSESSMENT/).

This definitely used to work when I wrote this test, so this must be a regression in systemd.
