From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/znc: add maintainers, password tip
Date: Thu, 03 Dec 2026 01:04:29 +0000
Message-ID: <86226.c7363919776@nixpkgs.nixlore.dev>
In-Reply-To: <86226@nixpkgs.nixlore.dev>
References: <86226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86226#issuecomment-7363919776
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for this!
- `services.znc.proxychains.enable` doesn't enable or assert `programs.proxychains.enable`; without `/etc/proxychains.conf`, `proxychains4` silently falls back to its packaged config (`strict_chain`, `socks4 127.0.0.1 9050`).
- `ExecStart` hardcodes `pkgs.proxychains`, so `programs.proxychains.package` is ignored.
