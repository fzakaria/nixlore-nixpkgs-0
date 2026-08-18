From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.options: add `mkEnabledOption`
Date: Tue, 18 Aug 2026 16:12:22 +0000
Message-ID: <553735.c5330933006@nixpkgs.nixlore.dev>
In-Reply-To: <553735@nixpkgs.nixlore.dev>
References: <553735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553735#issuecomment-5330933006
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use `mkEnableOption` to not have to specify type and default (and `example` since it's already there) multiple times everywhere.

If it didn't exist I would probably have end up reproducing it from first principles (which is what happed for `mkEnabledOption`/`mkEnableOption'` before authoring this PR).

About:
```nix
mkEnableOption "foo" // { description = …; };
```

This is only needed when you don't want `Whether to enable ` prepended, which I am not sure should be encouraged, at least for `Whether to ` which forces a boolean outcome.

I would have preferred `mkEnableOption` to be in the first place:
```nix
mkBoolOption = {
  name,
  default ? false,
  extraDescription ? "",
  example ? !default,
}:
# …
```

To make optionally extending it in an easier way, yet enforcing the `Whether to …` framework.
The `Whether to ` enforcement might also be dropped if ends up not being desired, what objectively matters is to reduce code duplication, especially when common patterns arise.

I would be willing to deprecate (warn only) `mkEnableOption` for the `mkBoolOption` function above and close this PR instead
