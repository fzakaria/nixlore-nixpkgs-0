From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linphonePackages: update & refactor
Date: Sat, 20 Sep 2025 14:27:45 +0000
Message-ID: <444603.c3315003025@nixpkgs.nixlore.dev>
In-Reply-To: <444603@nixpkgs.nixlore.dev>
References: <444603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444603#issuecomment-3315003025
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @philiptaron for the quick and detailed review!

I'll have a look at your suggestions in detail successively, as for your main point:

> My only really substantial piece of feedback is that I don't know if linphonePackages really needs to exist. Pulling all the various vendored libraries into a scope is a really good idea. It can happen inside of pkgs/by-name/li/linphone, keeping the rules of by-name. After all, it'd be pretty unexpected to have other applications make use of linphone versions outside of the derivation, right? Other than plugins.

There are _some_ packages that depend on linphone libraries, which, to my limited understanding, aren't just plugins for other linphone apps, and also aren't developed by BC. Examples in nixpkgs (that I had to modify) are `trx` and `libosmoabis`. `trx` appears to be a standalone application, and `libosmoabis` seems to be used as part of a different application suite.
