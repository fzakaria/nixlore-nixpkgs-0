From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anthy: 9100h -> 1.0.0.20260213
Date: Wed, 02 Dec 2026 22:49:04 +0000
Message-ID: <549008.rc4777224393@nixpkgs.nixlore.dev>
In-Reply-To: <549008.patch.1765e9152a6b@nixpkgs.nixlore.dev>
References: <549008@nixpkgs.nixlore.dev> <549008.patch.1765e9152a6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549008#discussion_r4777224393
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anthy-unicode/package.nix b/pkgs/by-name/an/anthy-unicode/package.nix

Add a release note to `doc/release-notes/rl-2705.section.md` under `Backward Incompatibilities.`

Here's one made by claude
```
- `anthy` has been switched to [anthy-unicode](https://github.com/fujiwarat/anthy-unicode), a maintained fork of the original Anthy, which is no longer developed.
  The fork uses UTF-8 instead of EUC-JP and renames almost everything it installs:
  - The programs are now `anthy-agent-unicode`, `anthy-dic-tool-unicode` and `anthy-morphological-analyzer-unicode`. They default to UTF-8; pass `--eucjp` for the old encoding.
  - The libraries are now `libanthy-unicode`, `libanthydic-unicode` and `libanthyinput-unicode`, found through the `anthy-unicode` pkg-config module. Code that links `-lanthy` or looks for the `anthy` pkg-config module must be updated.
  - The system configuration file is now `etc/anthy-unicode.conf`, and the dictionary data is in `share/anthy-unicode`.
  - User dictionaries now live in `$XDG_CONFIG_HOME/anthy` (default `~/.config/anthy`) instead of `~/.anthy`.
    Dictionaries in `~/.anthy` are still read, but Anthy logs a warning asking you to move them.
    Text dictionaries in EUC-JP can be converted with `anthy-dic-tool-unicode --migrate`.
```
