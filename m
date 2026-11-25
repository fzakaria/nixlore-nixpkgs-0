From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/pretix: starts but only shows Bad Request
Date: Wed, 25 Nov 2026 17:39:29 +0000
Message-ID: <593145.c7169815478@nixpkgs.nixlore.dev>
In-Reply-To: <593145@nixpkgs.nixlore.dev>
References: <593145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/593145#issuecomment-7169815478
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, when I remove our location overrides I get the HTTP 400 and it is due to `recommendedProxySettings` leaking in.

In your nginx vhost add

```nix
locations."/".recommendedProxySettings = false;
```
