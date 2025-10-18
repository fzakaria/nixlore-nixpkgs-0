From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pcscd: etc
Date: Sat, 18 Oct 2025 11:44:27 +0000
Message-ID: <452666.c3418315580@nixpkgs.nixlore.dev>
In-Reply-To: <452666@nixpkgs.nixlore.dev>
References: <452666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452666#issuecomment-3418315580
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that these hardening directives were added in `2.3.2` while we're still using `2.3.0`. Since `pkgs.pcsclite` comes with `$out/lib/systemd/system/pcscd.service`, any changes made to `systemd.services.pcscd` will become an override in `/etc/systemd/system/pcscd.service.d/overrides.conf`. Instead of overriding all of these manually, maybe it would be better to just bump the package to `2.3.3`?
