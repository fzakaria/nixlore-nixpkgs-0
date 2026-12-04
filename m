From: "naderhaj" <naderhaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z: init at 1.12
Date: Fri, 04 Dec 2026 13:56:54 +0000
Message-ID: <597161.r6190226196@nixpkgs.nixlore.dev>
In-Reply-To: <597161@nixpkgs.nixlore.dev>
References: <597161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597161#pullrequestreview-6190226196
X-GitHub-Login: naderhaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built on `aarch64-darwin`.
`z.sh` and the man page are installed, sourcing `z.sh` then `z tmp` jumps to `/private/tmp`.

```bash
bash-5.3$ . ~/.cache/nixpkgs-review/pr-597161/results/z-aarch64-darwin/share/z/z.sh
bash-5.3$ cd /tmp
bash-5.3$ cd ~
bash-5.3$ z tmp
bash-5.3$ pwd
/private/tmp
```

However `mainProgram = "z"` should be removed. The package has no `bin/` and running `nix run nixpkgs#z` would point to a file that doesn't exist.

@coolcuber I think a symlink in `bin/` wouldn't work here because z has to be sourced into the shell.
