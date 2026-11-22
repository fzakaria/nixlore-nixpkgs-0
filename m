From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] superfile: 1.6.0 -> 1.6.1
Date: Sun, 22 Nov 2026 23:54:12 +0000
Message-ID: <591404.c7087916797@nixpkgs.nixlore.dev>
In-Reply-To: <591404@nixpkgs.nixlore.dev>
References: <591404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591404#issuecomment-7087916797
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased onto current master (`0cb961601d0d`) and built locally on a remote builder, tests included (`doCheck`):

- `x86_64-linux`: :white_check_mark:
- `aarch64-linux`: :white_check_mark: (qemu-user emulation; `checkPhase` passed incl. `TestZoxide`)

The `aarch64-linux` failure in the nixpkgs-review run was `TestZoxide/Multi-space_directory_name_navigation` hitting its `assert.Eventually` timeout (`Condition never satisfied`), which looks like a timing flake on a loaded runner and not a packaging problem.

The `aarch64-darwin` failure (`TestFileDelete/Move_to_trash`, same `Condition never satisfied` timeout) I could not reproduce, as I have no darwin builder.
