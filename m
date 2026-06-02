From: "llyama" <llyama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services.resolved: incorrectly generates the configuration file
Date: Tue, 02 Jun 2026 13:52:59 +0000
Message-ID: <480964.c4603078296@nixpkgs.nixlore.dev>
In-Reply-To: <480964@nixpkgs.nixlore.dev>
References: <480964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480964#issuecomment-4603078296
X-GitHub-Login: llyama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just upgraded to 26.05 and got hit by this. Setting `services.resolved.settings.Resolve.FallbackDNS = [ ]` does not clear it in `/etc/systemd/resolved.conf` like it did prior. You have to set `FallbackDNS = null`.

This is going to catch people out as unless you check it manually you are unlikely to notice.
