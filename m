From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/programs/ssh: unable to use libykcs11.so or opensc-pkcs11.so since NixOS 26.05
Date: Mon, 08 Jun 2026 22:25:06 +0000
Message-ID: <526515.c4654074960@nixpkgs.nixlore.dev>
In-Reply-To: <526515@nixpkgs.nixlore.dev>
References: <526515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526515#issuecomment-4654074960
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diffing the `strace -f` of ssh-agent in broken vs working case:
- the beginning of both strace is the same (only different pid and addr),
- the broken ssh-agent immediately calls `close(5)` after `read(5, "\f\0\0\0\1\0\0\0h\0\0\0\23ecdsa-sha2-nistp256"..., 132) = 132` (the working ssh-agent does the same `read` without calling close),
- Because `close(5)` is send by ssh-agent to opensc-pkcs11, then opensc-pkcs11 runs `read(0, "", 16284) = 0` and `exit_group(0) = ?` only in the broken ssh-agent strace.

So there is something making ssh-agent close the pipe after getting the public key from `opensc-pkcs11.so`.
