From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] various: avoid throwing for invalid platforms combinations in CI
Date: Sat, 19 Jul 2025 13:48:17 +0000
Message-ID: <426645.c3092361031@nixpkgs.nixlore.dev>
In-Reply-To: <426645@nixpkgs.nixlore.dev>
References: <426645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426645#issuecomment-3092361031
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm curious about what the message will look like and how it'll guide contributors to fix the problem, but not directly relevant to this PR.

When I revert the `beamPackages.lfe` change in https://github.com/NixOS/nixpkgs/pull/426629 and run the first step of CI, this fails with this:
```
[...]
       … while evaluating package set attribute path 'beam28Packages.lfe'
[...]
       … from call site
         at /nix/store/d6hhbzw8dp90l99j17knk1mk6kzy88qx-source/pkgs/development/beam-modules/default.nix:95:17:
           94|       lfe = lfe_2_1;
           95|       lfe_2_1 = lib'.callLFE ../interpreters/lfe/2.1.nix { inherit erlang buildRebar3 buildHex; };
             |                 ^
           96|
[...]
       … in the condition of the assert statement
         at /nix/store/d6hhbzw8dp90l99j17knk1mk6kzy88qx-source/pkgs/development/interpreters/lfe/generic-builder.nix:48:1:
           47| in
           48| assert (assertMsg (versionAtLeast maximumOTPVersion mainVersion)) ''
             | ^
           49|   LFE ${version} is supported on OTP <=${maximumOTPVersion}, not ${mainVersion}.
[...]
       … while calling the 'throw' builtin
         at /nix/store/d6hhbzw8dp90l99j17knk1mk6kzy88qx-source/lib/asserts.nix:50:34:
           49|   # TODO(Profpatsch): add tests that check stderr
           50|   assertMsg = pred: msg: pred || builtins.throw msg;
             |                                  ^
           51|

       error: LFE 2.1.4 is supported on OTP <=27, not 28.
```
So if you reintroduce such a throw, eval will... show you exactly that throw. Which is exactly what we want.

There's not much more that we can do on top, because the error messages can't be caught and rethrown :/

(Edit: added more of the stacktrace)
