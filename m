From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/firefox-syncserver: Crashes with Access denied for user 'firefox-syncserver'@'localhost'
Date: Fri, 26 Dec 2025 10:47:12 +0000
Message-ID: <455602.c3692683230@nixpkgs.nixlore.dev>
In-Reply-To: <455602@nixpkgs.nixlore.dev>
References: <455602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455602#issuecomment-3692683230
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had already switched to DynamicUser=false before, but during the upgrade to 25.11 I encountered this crash and [this comment](https://github.com/NixOS/nixpkgs/issues/455602#issuecomment-3497326152) solved the crash. However, the server is not really functional:

https://github.com/user-attachments/assets/7d3e4c52-6800-445a-9e77-668327369ebc

clicking on "sync now" does not result in the last sync being 0 minutes ago, and checking/unchecking password sync has no effect: the checkbox resets to its original state.

I bisected the issue down to this commit: a3d749711c5a3a2604b983c52e67bfe34e7c96ac syncstorage-rs: 0.18.3 -> 0.19.1

given the changelog I suspect the issue is solved in https://github.com/mozilla-services/syncstorage-rs/pull/1856 which is not present in a release yet. However I failed to cherry-pick the patch to the latest release. To have a functional syncserver, I must either keep on 0.18.3 or run master
