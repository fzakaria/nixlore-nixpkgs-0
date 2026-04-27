From: "utkarshgupta137" <utkarshgupta137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.formats.toml: strings are generated in single quotes, which isn't recognized by some programs
Date: Mon, 27 Apr 2026 13:03:16 +0000
Message-ID: <513610.c4327178280@nixpkgs.nixlore.dev>
In-Reply-To: <513610@nixpkgs.nixlore.dev>
References: <513610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513610#issuecomment-4327178280
X-GitHub-Login: utkarshgupta137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let me be clearer. The following nix:
```nix
chars = "\\u001BT";
```
used to generate TOML
```toml
chars = "\u001BT"
```
& it is now generating TOML
```toml
chars = '\u001BT'
```
which breaks how Alacritty parses it. With double quotes, Alacritty identifies `"\u001B"` as `<ESC>` while with `'\u001B'` it treats it as a literal.
