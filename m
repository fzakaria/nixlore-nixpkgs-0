From: "sei40kr" <sei40kr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zinit: fix installation path of share/ files
Date: Sun, 26 Apr 2026 15:22:45 +0000
Message-ID: <513440.c4322352321@nixpkgs.nixlore.dev>
In-Reply-To: <513440@nixpkgs.nixlore.dev>
References: <513440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513440#issuecomment-4322352321
X-GitHub-Login: sei40kr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Verified locally on `x86_64-linux`:

**Build**: `nix-build -A zinit` succeeds. Resulting layout:

```
$out/share/zinit/
├── _zinit, zinit*.zsh
└── share/
    ├── git-process-output.zsh  (0555)
    └── rpm2cpio.zsh            (0444)
```

**Runtime**: sourcing `$out/share/zinit/zinit.zsh` resolves `ZINIT[BIN_DIR]` to `$out/share/zinit` (via `${ZINIT[ZERO]:h}` at `zinit.zsh:35`), and `zinit zstatus` reports:

```
Zinit's binary directory: /nix/store/.../share/zinit
Loaded plugins: 1
```

`${ZINIT[BIN_DIR]}/share/git-process-output.zsh` and `${ZINIT[BIN_DIR]}/share/rpm2cpio.zsh` both resolve correctly, matching the upstream repo layout. LGTM.
