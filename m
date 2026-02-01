From: "sandorex" <sandorex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchurl: crash when hash is too long
Date: Sun, 01 Feb 2026 19:24:01 +0000
Message-ID: <486006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/486006
X-GitHub-Login: sandorex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have found this by accident when trying to package an application and it managed to reproduce it in repl

When ran as part of a derivation it is a silent crash with exit code of 1 and no messages at all
```
% nix build .#QuickPiperAudiobook
% nix log .#QuickPiperAudiobook
```
```
% nix repl
Nix 2.31.2
Type :? for help.
nix-repl> nixpkgs = import <nixpkgs> {}

nix-repl> nixpkgs.fetchurl { url = "?"; hash = "sha256-827c5b7ad0db879a291b52af5787c903921c91ffdab6cdafc9744b4a4e6c8a3"; }
error: boost::too_few_args: format-string referred to more arguments than were passed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/486006
