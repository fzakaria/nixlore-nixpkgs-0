From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnomeExtensions.gtk4-desktop-icons-ng-ding: cannot run apps without execute bit on .desktop
Date: Fri, 07 Nov 2025 04:40:54 +0000
Message-ID: <459293.c3500679284@nixpkgs.nixlore.dev>
In-Reply-To: <459293@nixpkgs.nixlore.dev>
References: <459293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459293#issuecomment-3500679284
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://discourse.nixos.org/t/desktop-icons-ng-permission-issue/71813/3?u=waffle8946, ~~this is likely a DING issue.~~ Actually you're breaking DING via your symlink.

But also,

> * install package
> * Enable extension

Elaborate on these steps, what _exact_ code did you write?

> 3\. ln -s /run/current-system/sw/share/applications/somefile.desktop -> ~/Desktop/somefile.desktop

This doesn't make sense, don't do this. Just use the system desktop file.

> 2\. 
> 
> In order to avoid these copies de-synchronising between updates to the package, you should add some sort of "activation" program in your NixOS config that correctly performs the above operations automatically

You could do this with https://github.com/feel-co/hjem, but obviously I wouldn't recommend this for the reasons above.
