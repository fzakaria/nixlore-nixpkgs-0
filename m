From: "VlaDexa" <VlaDexa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchzip: stripRoot = false still strips root
Date: Sat, 26 Jul 2025 10:42:43 +0000
Message-ID: <428567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428567
X-GitHub-Login: VlaDexa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the example below, I would expect fetchzip to keep the root yt_dlp_plugins root directory, but it doesn't.
```
nix-repl> pkgs = import <nixpkgs> {}                                                                                                                                                                                                                 

nix-repl> builtins.readDir (pkgs.fetchzip {stripRoot = false; url = "https://github.com/Brainicism/bgutil-ytdlp-pot-provider/releases/download/1.1.0/bgutil-ytdlp-pot-provider.zip"; hash = "sha256-dC4QT6g7re5bYlhwLFu5liu9VOTmAPC39NUK/8qE3DM=";})
{ extractor = "directory"; }

nix-repl> builtins.readDir (pkgs.fetchzip {stripRoot = true; url = "https://github.com/Brainicism/bgutil-ytdlp-pot-provider/releases/download/1.1.0/bgutil-ytdlp-pot-provider.zip"; hash = "sha256-dC4QT6g7re5bYlhwLFu5liu9VOTmAPC39NUK/8qE3DM=";})  
{ extractor = "directory"; }
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/428567
