From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us: bwrap error on ubuntu with home-manager
Date: Fri, 19 Dec 2025 11:25:00 +0000
Message-ID: <472331.c3674696537@nixpkgs.nixlore.dev>
In-Reply-To: <472331@nixpkgs.nixlore.dev>
References: <472331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472331#issuecomment-3674696537
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be a very unfortunate interaction between Nix, bubblewrap and Ubuntu's Apparmor.

For reference: bubblewrap got introduced with https://github.com/NixOS/nixpkgs/pull/397036 , since zoom-us stopped working without.

At the moment I guess it will be impossible -- or very very hard -- to package `zoom-us` without bubblewrap, as I expect it to still use hardcoded paths, possible even more today.  It might be possible to replace bubblewrap with smart injections of [libredirect](https://search.nixos.org/packages?channel=unstable&query=libredirect), but I fear that to be a high maintenance burden.

Unfortunatelly, I can't say much about Apparmor.  It seems that is a general problem that affects more bubblewrap users on Ubuntu: https://github.com/NixOS/nixpkgs/pull/438492#issuecomment-3242377122 , https://github.com/NixOS/nixpkgs/issues/399300 .  While I think this should be solved by reconfiguring apparmor, I can't find a hint on how to do this with changing paths from Nix.  Maybe some Apparmor expert can help with this.
