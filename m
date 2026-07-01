From: "nicknovitski" <nicknovitski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fastlane: fails to launch on aarch64-darwin
Date: Wed, 01 Jul 2026 16:46:49 +0000
Message-ID: <534404.c4857884443@nixpkgs.nixlore.dev>
In-Reply-To: <534404@nixpkgs.nixlore.dev>
References: <534404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/534404#issuecomment-4857884443
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce this issue.

```
> nix shell github:NixOS/nixpkgs/nixos-26.05#fastlane
> fastlane --version

fastlane installation at path:
/nix/store/m6jdvii1vjw2ylf9c4a8phwlc8pmijgj-fastlane-2.232.2/lib/ruby/gems/3.4.0/gems/fastlane-2.232.2/bin/fastlane
-----------------------------
[✔] 🚀
fastlane 2.232.2
> nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.5.0, macOS 26.5.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.7+1`
 - nixpkgs: `/nix/store/vlq3lnsh2xij0d9blab16pq0sr09z4nl-source`
```

It's interesting that you're using determinate nix, but I'd be quite shocked if that was the problem.  Does anything different happen if you use `nix shell --ignore-env`, or run `nix run github:NixOS/nixpkgs/nixos-26.05#fastlane -- --help`?

I considered adding a simple install check to the package, but it looks like the bundlerApp function doesn't support that yet.  That should probably change.
