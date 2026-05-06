From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yazi-unwrapped: 26.1.22 -> 26.5.6
Date: Wed, 06 May 2026 13:04:28 +0000
Message-ID: <517299.c4388315572@nixpkgs.nixlore.dev>
In-Reply-To: <517299@nixpkgs.nixlore.dev>
References: <517299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517299#issuecomment-4388315572
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't compile on rust 1.94
```
error[E0658]: `if let` guards are experimental
  --> yazi-config/src/theme/icon.rs:53:9
   |
53 |             true if let Some(i) = self.dirs.matches(name) => Some(i),
   |                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
   |
   = note: see issue #51114 <https://github.com/rust-lang/rust/issues/51114> for more information
   = help: you can write `if matches!(<expr>, <pattern>)` instead of `if let <pattern> = <expr>`

error[E0658]: `if let` guards are experimental
  --> yazi-config/src/theme/icon.rs:54:10
   |
54 |             false if let Some(i) = self.files.matches(name) => Some(i),
   |                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
   |
   = note: see issue #51114 <https://github.com/rust-lang/rust/issues/51114> for more information
   = help: you can write `if matches!(<expr>, <pattern>)` instead of `if let <pattern> = <expr>`

error[E0658]: `if let` guards are experimental
  --> yazi-config/src/theme/icon.rs:55:10
   |
55 |             false if let Some(i) = self.exts.matches(file.url.ext().unwrap_or_default()) => Some(i),
   |                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
   |
   = note: see issue #51114 <https://github.com/rust-lang/rust/issues/51114> for more information
   = help: you can write `if matches!(<expr>, <pattern>)` instead of `if let <pattern> = <expr>`
```
