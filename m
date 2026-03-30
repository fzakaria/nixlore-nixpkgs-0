From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsi686Linux: force `i686-linux` on unsupported platforms
Date: Mon, 30 Mar 2026 01:06:43 +0000
Message-ID: <492186.c4151534031@nixpkgs.nixlore.dev>
In-Reply-To: <492186@nixpkgs.nixlore.dev>
References: <492186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492186#issuecomment-4151534031
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The weird conditional is from eb875b4a98cc48956f84f12e351cf8b6c0ae7f96. I don’t think anyone really likes it, but the alternative is special cases around eval errors in CI on other platforms. Ideally it would be in `variants.nix` (or removed entirely) but as long as other things reference it that’s not possible.

I believe the reason we don’t just always force the exact configuration is because you preferably want e.g. static, Musl, etc. to be inherited by `pkgsi686Linux`, it’s the usual composable package sets problem. I’m not sure there’s a strictly nicer way of addressing this wart that doesn’t involve cleaning up all `pkgsi686Linux` references in the tree, which might be difficult in some cases (multilib stuff).
