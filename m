From: "Rubikoid" <Rubikoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: curl: c-ares support breaks darwin sandbox
Date: Fri, 26 Dec 2025 13:58:27 +0000
Message-ID: <462625.c3692905158@nixpkgs.nixlore.dev>
In-Reply-To: <462625@nixpkgs.nixlore.dev>
References: <462625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462625#issuecomment-3692905158
X-GitHub-Login: Rubikoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also breaks things like `nix shell nixpkgs#package` on MacOS, if you
- have substituter higher priority than cache.nixos.org
- this substituter DNS resolves though `/etc/resolver/<domain>` functionality

with nice warning:
```
warning: error: unable to download 'https://<domain>/nix-cache-info': Could not resolve hostname (6) Could not resolve host: <domain> (DNS server returned answer with no data); retrying in 337 ms
```
