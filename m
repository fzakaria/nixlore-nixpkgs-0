From: "skaphi" <skaphi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtklib-ex: add wrapGAppsHook3
Date: Mon, 16 Feb 2026 19:42:01 +0000
Message-ID: <484819.c3910264404@nixpkgs.nixlore.dev>
In-Reply-To: <484819@nixpkgs.nixlore.dev>
References: <484819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484819#issuecomment-3910264404
X-GitHub-Login: skaphi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to reproduce it on my laptop on unstable, but the issue is not there on stable. Stable already has gnome 49 so must be due to some changes in unstable. Since nothing in this package should have changed, I would guess this is actually a regression/change in Gnome/QT wrappers. I found https://discourse.nixos.org/t/setting-schema-filechooser-is-not-installed-on-some-programs/66091 finding similar issues in other packages. 

I think you solution is more of a workaround than a proper fix and I do not really like the idea of adding GTK hooks to all QT apps over nixpkgs. But I looked around and found quite a few QT apps which use that hook. So I guess I am fine merging this if we cannot think of a better solution.
