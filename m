From: "irgolic" <irgolic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi: use cacert bundle instead of vendored CA bundle
Date: Sun, 25 Oct 2026 11:06:08 +0000
Message-ID: <578592.c6396850888@nixpkgs.nixlore.dev>
In-Reply-To: <578592@nixpkgs.nixlore.dev>
References: <578592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578592#issuecomment-6396850888
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I ran `nix run github:irgolic/nixpkgs/cacert/kodi#kodi` on x86_64-linux, then downloaded and launched the Advanced MAME Launcher. The add-on seems to download and install fine. Forgive the light testing, I don't use Kodi – I'm a Jellyfin maintainer :)

This is a small change that looks the same as most other fixes deployed in scope of https://github.com/NixOS/nixpkgs/issues/576541. It makes it so that Kodi uses the system trust store instead of the bundle crt to check what CAs it trusts, making it no longer trust the [compromised eMudhra CA](https://emudhra.we-have-a-problem.com/).
