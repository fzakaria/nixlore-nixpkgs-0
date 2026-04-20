From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: avoid crashing when fds are closed during switch by using `systemd-run --wait --verbose` instead of `systemd-run --pipe`
Date: Mon, 20 Apr 2026 17:47:43 +0000
Message-ID: <506897.c4283062927@nixpkgs.nixlore.dev>
In-Reply-To: <506897@nixpkgs.nixlore.dev>
References: <506897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506897#issuecomment-4283062927
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, this solution not only changes the log format but also slightly break the output:

This is colorized:
https://github.com/user-attachments/assets/9ae3e552-9cfc-410e-91b0-f422a2e9bc91

This is not:
https://github.com/user-attachments/assets/1b934ca4-c933-4e01-86b0-0d3d34c05359

And yes, I know that this being colorized may not be as consequential as the remote activation breaking, but I am sure people rely on the TTY being connected for other things too. So this is another thing that we need to ensure works if we ship this solution.
