From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: `firefox --new-instance` fails
Date: Mon, 14 Sep 2026 00:51:44 +0000
Message-ID: <562909.c5657534074@nixpkgs.nixlore.dev>
In-Reply-To: <562909@nixpkgs.nixlore.dev>
References: <562909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/562909#issuecomment-5657534074
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce with `--new-window` either. Tried both Wayland and X11 (just in case it would matter). That `--new-window` doesn't work probably means that your `firefox` call can't communicate to the running instance via dbus. Try: `MOZ_LOG=nsDBusRemoteClient:5 firefox --new-window` and see if it gives more info. (Any dbus related warnings / logs in journal?)
