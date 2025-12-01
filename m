From: "WeetHet" <WeetHet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-run: init at 0.1.0.0-alpha.2
Date: Mon, 01 Dec 2025 19:09:35 +0000
Message-ID: <464655.c3598425854@nixpkgs.nixlore.dev>
In-Reply-To: <464655@nixpkgs.nixlore.dev>
References: <464655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464655#issuecomment-3598425854
X-GitHub-Login: WeetHet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would say this package is to simple. It can be easily replaced by a one liner.
>
> ```
> nix-run() {
>   "$(nix-instantiate --raw --eval --expr "with (import <nixpkgs> {}); lib.getExe $1")"
> }
> ```
This is not even close to everything my package does. Have you actually looked into it? Stuff like this:
```
nix-run https://github.com/tm-a-t/TGPy/archive/refs/heads/master.zip \
  --arg pkgs "import <nixpkgs> {}" \
  -A package \
  --log-format multiline-with-logs
```
is not supported by your one liner. Please read the usage docs first before saying something like this
