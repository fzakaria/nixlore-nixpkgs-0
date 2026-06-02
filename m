From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs-lib/formats: reimplement toml.generate with Rust
Date: Tue, 02 Jun 2026 22:20:40 +0000
Message-ID: <513796.c4607461838@nixpkgs.nixlore.dev>
In-Reply-To: <513796@nixpkgs.nixlore.dev>
References: <513796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513796#issuecomment-4607461838
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Humm, Alacritty in home-manager needs TOML outputting something like:
```toml
[[keyboard.bindings]]
chars = "\u001d"
key = "RBracket"
mods = "Alt"
```
But after this PR I'm getting:
```toml
chars = '\u001d'
```
Which does not work as intended.

Curiously they have a hack in-place:
https://github.com/nix-community/home-manager/blob/f384af1bec6423a0d4ba1855917ab948f64e5808/modules/programs/alacritty.nix#L99-L107

But neither `chars = "\\\\u0000"` nor `chars = "\\u0000"` seems to take effect anymore.
