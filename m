From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Handling the loss of overridability during by-name migrations
Date: Wed, 26 Aug 2026 15:05:17 +0000
Message-ID: <537188.c5427291405@nixpkgs.nixlore.dev>
In-Reply-To: <537188@nixpkgs.nixlore.dev>
References: <537188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/537188#issuecomment-5427291405
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* some prior art of exploring this problem space: https://github.com/NixOS/nixpkgs/issues/404946

Instead of changing the by-name machinery I like using option 3. However, i'd love a better alternative to `removeAttrs`, and it is not a complete solution since while it supports the original overrides it doesn't "advertise" them:

``` 
nix-repl> lib.attrNames kuma.override.__functionArgs
[
  "buildGoModule"
  "components"
  "coredns"
  "enableGateway"
  "fetchFromGitHub"
  "installShellFiles"
  "isFull"
  "lib"
  "pname"
  "stdenv"
]

nix-repl> lib.attrNames kumactl.override.__functionArgs
[ "kuma" ]
```
