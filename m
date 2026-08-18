From: "SchahinRohani" <SchahinRohani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] infisical: move to pkgs/by-name
Date: Tue, 18 Aug 2026 20:32:19 +0000
Message-ID: <551194.c5333714458@nixpkgs.nixlore.dev>
In-Reply-To: <551194@nixpkgs.nixlore.dev>
References: <551194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551194#issuecomment-5333714458
X-GitHub-Login: SchahinRohani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hauskens  No worries, that's expected for this PR!

`nixpkgs-review` figures out which package attributes actually changed between the base revision and the PR evaluation, and only picks those for rebuilding. Since this is just a `pkgs/by-name` migration and the package definition itself didn't change, `pkgs.infisical` should evaluate to the same output path as before - so there's simply nothing for `nixpkgs-review` to build, hence `Nothing to be built`.

If a refactor-only PR like this *did* end up with a different output path, that would actually be a pretty useful hint that something got changed unintentionally during the move.

If you want to double-check that, you can compare

```
nix eval --raw ./nixpkgs#infisical.outPath
```

in the review checkout against the same evaluation on the base commit - they should come out identical.

And if you'd like to pull `infisical` into the review anyway, this should do it:

```
nixpkgs-review pr -p infisical 551194
```

Thanks for reviewing!
