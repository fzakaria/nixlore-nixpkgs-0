From: "GeekDuanLian" <GeekDuanLian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: make-initrd-ng: fails on NixOS 26.05+ due to ncurses 6.6 case-hack broken symlinks in initrd
Date: Mon, 24 Aug 2026 10:08:26 +0000
Message-ID: <550124.c5393727641@nixpkgs.nixlore.dev>
In-Reply-To: <550124@nixpkgs.nixlore.dev>
References: <550124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/550124#issuecomment-5393727641
X-GitHub-Login: GeekDuanLian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For macOS hosts using a case-sensitive `/nix` volume, I was able to resolve this by setting `use-case-hack = false` in the Nix daemon configuration. After disabling it, rebuilding `ncurses` preserves the case-sensitive terminfo paths correctly (e.g. `l` and `L`) instead of producing `l~nix~case~hack~1`, and the build succeeds.

https://github.com/user-attachments/assets/fec1ef98-35b7-4f27-90ad-a6b315f25679
