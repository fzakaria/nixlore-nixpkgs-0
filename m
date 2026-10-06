From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use systemdLibs for logging and monitoring agents
Date: Tue, 06 Oct 2026 21:27:46 +0000
Message-ID: <569813.c6025779354@nixpkgs.nixlore.dev>
In-Reply-To: <569813@nixpkgs.nixlore.dev>
References: <569813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569813#issuecomment-6025779354
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke log shipping with alloy because `systemdLibs` is built without compression support, and so alloy fails to dlopen zstd to decompress the systemd journal.

An override that sets
```nix
systemdLibs = pkgs.systemdLibs.override { withCompression = true; };
```
fixes the issue.
