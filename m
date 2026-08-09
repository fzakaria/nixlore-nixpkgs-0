From: "imcvampire" <imcvampire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openlogi: 0.3.4 -> 0.6.25, add Linux support
Date: Sun, 09 Aug 2026 18:15:15 +0000
Message-ID: <550846.c5233039941@nixpkgs.nixlore.dev>
In-Reply-To: <550846@nixpkgs.nixlore.dev>
References: <550846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550846#issuecomment-5233039941
X-GitHub-Login: imcvampire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for running that, @imcvampire — it closes the gap I was asking about.
> 
> For anyone skimming the :x:: **`openlogi` built on every platform it targets, including `aarch64-darwin`.** The header is an aggregate; the only failure is `tests.config-nix-unit`, a different package.
> 
> | Platform | `openlogi` | `tests.config-nix-unit` |
> | --- | --- | --- |
> | `x86_64-linux` | ✅ | ✅ |
> | `aarch64-linux` | ✅ | ✅ |
> | `x86_64-darwin` | *no rebuilds* | — |
> | `aarch64-darwin` | ✅ | ❌ |
> 
> That settles the one claim in this PR with no build behind it: `cargo-bundle` still produces a valid `.app` from the committed `AppIcon.icns`, so dropping `resvg` and `libicns` is safe.
> 
> `tests.config-nix-unit` (`pkgs/test/config-nix-unit.nix`) is a `nix-unit` test over the package-set config — no dependency either way, and it appears in nearly every PR's impacted set. On this same commit it passed on both Linux arches; only the platform differs, and this PR touches one file.
> 
> I couldn't read that job's log, so I can't show it also fails on `master`. If it turns out this PR causes it, I'll fix it.
> 

I believe the logs is public. Could you re-try?
