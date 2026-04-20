From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: avoid crashing when fds are closed during switch by using `systemd-run --wait --verbose` instead of `systemd-run --pipe`
Date: Mon, 20 Apr 2026 07:37:02 +0000
Message-ID: <506897.c4278707609@nixpkgs.nixlore.dev>
In-Reply-To: <506897@nixpkgs.nixlore.dev>
References: <506897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506897#issuecomment-4278707609
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, when I first implemented `systemd-run` in the legacy `nixos-rebuild`, I am sure that it worked as expected (closing the connection didn't stop the deployment). So if anything, the fact that the new Rust rewrite panics when the FD closes while the old Perl version didn't is a regression, and I think it should be treated as such.
