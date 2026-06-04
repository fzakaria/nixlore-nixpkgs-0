From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6Packages: remove unused stdenv argument
Date: Thu, 04 Jun 2026 20:49:39 +0000
Message-ID: <528088.c4625993327@nixpkgs.nixlore.dev>
In-Reply-To: <528088@nixpkgs.nixlore.dev>
References: <528088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528088#issuecomment-4625993327
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that overriding `qt6Packages` doesn't also automatically override `kdePackages`, and `qt6Packages` takes `kdePackages` as a dependency,

I'm aware of that, and I believe it shouldn't be too hard to make `qt6Packages` not depend on `kdePackages`, and make only `kdePackages` depend on `qt6Packages`. I intend to do that in followup PRs. I'm pretty sure the current situation doesn't worsen the situation.

> I don't know if this is a Chesterson's fence.

So I checked `git blame` on these `all-packages.nix` lines, and couldn't spot anything suspicious. The usage of `import` is there since qt6 was introduced in 5baa20d7c8bd2b04ac30316d4c8ee4d8f4db3ad6 , and at that point there also the `qt6` attribute set was defined with `import`. For reference, the `qt6` attribute set was converted to use `callPackage` in 9604890e7228b5e389e28a53cbbb31a9b4a27bb6 by `@NickCao`.
