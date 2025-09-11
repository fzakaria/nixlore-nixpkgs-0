From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: fix local full eval
Date: Thu, 11 Sep 2025 17:51:43 +0000
Message-ID: <442035.c3282068604@nixpkgs.nixlore.dev>
In-Reply-To: <442035@nixpkgs.nixlore.dev>
References: <442035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442035#issuecomment-3282068604
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did try this command on a different branch, but got the same error that we're trying to fix here:

```
error: path '/nix/store/l97f2vbxnydlixgk6lkky2pmbd43w68g-nixpkgs-eval-aarch64-linux' does not exist and cannot be created
```

But it will be there with or without `--option allow-import-from-derivation false`.

But indeed, *with* this PR\*, it does make a difference - because `builtins.readFile` then throws:

```
error: cannot build '/nix/store/qzpdaf0aac1z3hhbcsrr6173wask108s-nixpkgs-eval-aarch64-linux.drv^out' during evaluation because the option 'allow-import-from-derivation' is disabled
```

I don't think we can change that, ever?


Edit:
\* to clarify: It does with this PR, because the bug before is fixed. This PR does not *introduce* IFD, though.
