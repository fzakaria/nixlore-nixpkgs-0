From: "valpackett" <valpackett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: veloren: nixos assets path doesn't work when launched via $PATH / bare name
Date: Fri, 26 Sep 2025 07:14:59 +0000
Message-ID: <446235.c3337099002@nixpkgs.nixlore.dev>
In-Reply-To: <446235@nixpkgs.nixlore.dev>
References: <446235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446235#issuecomment-3337099002
X-GitHub-Login: valpackett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eclairevoyant `canonicalize` of *what*? Of the path `/proc/self/exe` points to. You **can't** use the first CLI argument, because when launching from `$PATH` by binary name there's **no** path there, only the basename.

```rust
std::env::current_exe()?.canonicalize()
```
