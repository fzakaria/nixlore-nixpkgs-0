From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] kdePackages: Plasma 6.5.5 -> 6.6
Date: Fri, 23 Jan 2026 11:29:18 +0000
Message-ID: <479797.c3789819294@nixpkgs.nixlore.dev>
In-Reply-To: <479797@nixpkgs.nixlore.dev>
References: <479797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479797#issuecomment-3789819294
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Plasma login writes the last selected session in /var/lib/plasmalogin/state.conf as a path to /nix/store

This is unused, the correct file is `plasma-login-greeterstaterc`.

> Because of this, the selected session resets on each rebuild and defaults to the x11 session

Fixed that.

> I think it's better to remove the session units from plasma-workspace package and create separate packages for the x11 session and the wayland session like archlinux does

No, this is too much work for something that will go away in 6.7.

> I don't know how to set the default session in plasma-login, the only thing I found in the upstream config is Autologin.Session

`Greeter.PreselectedSession`.
