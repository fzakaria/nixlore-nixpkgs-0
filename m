From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] various: reduce // merges, optimize ++ chains across hot paths
Date: Fri, 24 Apr 2026 17:00:44 +0000
Message-ID: <506793.rc3139195255@nixpkgs.nixlore.dev>
In-Reply-To: <506793.rc3036244529@nixpkgs.nixlore.dev>
References: <506793@nixpkgs.nixlore.dev> <506793.rc3036244529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506793#discussion_r3139195255
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -107,8 +107,9 @@ rec {
>          passthru = if drv ? passthru then drv.passthru else { };
>        }
>        // (drv.passthru or { })

The three lines aren't duplicative in effect:
- `passthru = if drv ? passthru then drv.passthru else {}` preserves the literal `.passthru` attribute on the result.
- `// (drv.passthru or {})` spreads passthru's contents at the top level (the nixpkgs convention for `pkg.tests` etc.).

They're also pre-existing — this commit only adjusts the `__spliced` block below. The pattern dates from the 2012 "overrideDerivation: Simplify" revert chain. I'd prefer to leave the passthru handling out of this perf-focused PR.
