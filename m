From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/modules/system/boot/systemd.nix: `systemd.mounts`: Unit names not properly derived
Date: Mon, 08 Jun 2026 20:44:04 +0000
Message-ID: <515270.c4653365965@nixpkgs.nixlore.dev>
In-Reply-To: <515270@nixpkgs.nixlore.dev>
References: <515270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515270#issuecomment-4653365965
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `systemd-escape` and reading it back in into the evaluator is IFD, so it cannot work on nixpkgs.

`escapeSystemdPath` already calls `normalizePath` internally, but that doesn't do canonicalization - so `.` path segments are not removed, and `..` don't pop the parent.

There seems to be no `canonicalizePath` yet.
