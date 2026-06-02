From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services/networking/wpa_supplicant.nix: failed chown due to Read-only file system
Date: Tue, 02 Jun 2026 11:30:49 +0000
Message-ID: <526488.c4601951301@nixpkgs.nixlore.dev>
In-Reply-To: <526488@nixpkgs.nixlore.dev>
References: <526488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526488#issuecomment-4601951301
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also hit this issue, for (it sounds like) the same reason. Another workaround is placing the file anywhere other than /etc/wpa_supplicant, I moved mine back to /etc/wpa_supplicant.conf.

The idea is that when you configure wpa_supplicant imperatively, files in /etc/wpa_supplicant have to be writable by the daemon (because it can update them). The `extraConfigFiles` instead are meant be extra files that the daemon will load but never touch, so ideally they belong to somewhere in you NixOS configuration, not in /etc/wpa_supplicant.

That said, the fact the service fails is really a bug, so I will try to fix this, even if it's an edge case.
