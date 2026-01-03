From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] vendor patches from opened prs
Date: Sat, 03 Jan 2026 01:29:30 +0000
Message-ID: <476406.c3706576862@nixpkgs.nixlore.dev>
In-Reply-To: <476406@nixpkgs.nixlore.dev>
References: <476406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476406#issuecomment-3706576862
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```sh
nix run nixpkgs#ripgrep -- \
  -U -n 'fetchpatch2?\s*\{[^}]*?\burl\s*=\s*"([^"]+)";' -r '$1' pkgs \
  | grep "github.com" \
  | paste \
  | nix run nixpkgs#filterpath \
  | sort \
  | uniq
```
gives me 1468 but your list as 1438 🤔
