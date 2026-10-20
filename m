From: "bodby" <bodby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] factor-lang: 0.101 -> 0.102; Switch to pcre2; mark old versions for removal
Date: Tue, 20 Oct 2026 14:46:14 +0000
Message-ID: <573955.c6293621681@nixpkgs.nixlore.dev>
In-Reply-To: <573955@nixpkgs.nixlore.dev>
References: <573955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573955#issuecomment-6293621681
X-GitHub-Login: bodby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've seen that, but couldn't you use

```nix
{
  buildPhase = ''
    runHook preBuild
    # and $src or env.FACTOR_ROOTS would be vocabTree. I don't know what happens next.
    factor -roots="$src" build-magic-to-$out
    runHook postBuild
  '';

  nativeBuildInputs = [ factor-lang ];
}
```

or something of the sort in `buildFactorApplication` and avoid overriding `factor-lang` entirely?

"Runtime" also means during phases; you have Factor running then and it should be able to compile to a native binary there?
