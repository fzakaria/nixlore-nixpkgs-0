From: "athre0z" <athre0z@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: teamspeak6-client
Date: Sat, 23 May 2026 23:41:23 +0000
Message-ID: <523080.c4526825952@nixpkgs.nixlore.dev>
In-Reply-To: <523080@nixpkgs.nixlore.dev>
References: <523080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523080#issuecomment-4526825952
X-GitHub-Login: athre0z
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, seems like that's the issue. Perhaps rolling a custom derivation that uses curl directly and sets user agent would fix it. Not sure if it would be appreciated though, given that TS is obviously trying to block automated downloads and it would be bypassing it.

In the mean time, this can be used after downloading with browser:
```
nix run --impure --expr 'with import <nixpkgs> {}; pkgs.teamspeak6-client.overrideAttrs (_: _: { src = ./teamspeak-client.tar.gz; })' 
```
**Edit:** ah, not necessarily intentional. The problem is that `curl` runs into a Cloudflare challenge page. Might be accidental side effect of DDoS protection / WAF.
