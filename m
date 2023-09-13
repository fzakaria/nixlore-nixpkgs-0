From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/installer/tools: refactor to allow overriding installer tools.
Date: Wed, 13 Sep 2023 10:32:42 +0000
Message-ID: <249092.c1717371867@nixpkgs.nixlore.dev>
In-Reply-To: <249092@nixpkgs.nixlore.dev>
References: <249092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249092#issuecomment-1717371867
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This could be solved more generally by making something like an option `environment.globalPackages` whose contents are written to `environment.systemPackages` but in an overridable manner, e.g.
```
environment.globalPackages.<name>.enable
environment.globalPackages.<name>.package
```
We can still have even more high level options that control groups of packages, but by switching more modules to `globalPackages`, they'd be uniformly overridable with little effort. Somewhat less discoverable though, I have to admit.

What do you think?
