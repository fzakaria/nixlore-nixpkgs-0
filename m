From: "langsjo" <langsjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stdenv: derivation evaluation fails when 'env' is not an attrset
Date: Wed, 16 Jul 2025 17:53:37 +0000
Message-ID: <425858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425858
X-GitHub-Login: langsjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not too sure if this is a bug per se, since `env` should be an attrset, but what caused this to happen seems unintentional, so just want to report it here. 

Commit https://github.com/NixOS/nixpkgs/commit/0c8cc4c19c7cc1cc91bf357fd74adf18d54921b6 introduced a change to pass `meta.mainProgram` as an environment variable in `mkDerivation`, which includes this diff:
```diff
-      envIsExportable = isAttrs env && !isDerivation env;
+      mainProgram = meta.mainProgram or null;
+      env' = env // lib.optionalAttrs (mainProgram != null) { NIX_MAIN_PROGRAM = mainProgram; };
+      envIsExportable = isAttrs env' && !isDerivation env';
```

Now, if `env` is not an attrset, evaluation fails due to having a non-attrset on the left side of the `//` operator. This also makes the `isAttrs env'` check redundant, as the `//` operator fails if either argument is a non-attrset, and always returns an attrset. Error:
```logs
       … in the left operand of the AND (&&) operator
         at /home/langsjo/git/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:721:38:
          720|       env' = env // lib.optionalAttrs (mainProgram != null) { NIX_MAIN_PROGRAM = mainProgram; };
          721|       envIsExportable = isAttrs env' && !isDerivation env';
             |                                      ^
          722|

       … while calling the 'isAttrs' builtin
         at /home/langsjo/git/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:721:25:
          720|       env' = env // lib.optionalAttrs (mainProgram != null) { NIX_MAIN_PROGRAM = mainProgram; };
          721|       envIsExportable = isAttrs env' && !isDerivation env';
             |                         ^
          722|

       … in the left operand of the update (//) operator
         at /home/langsjo/git/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:720:18:
          719|       mainProgram = meta.mainProgram or null;
          720|       env' = env // lib.optionalAttrs (mainProgram != null) { NIX_MAIN_PROGRAM = mainProgram; };
             |                  ^
          721|       envIsExportable = isAttrs env' && !isDerivation env';

       error: expected a set but found a list: [ ]
```

Previously, evaluation would only fail (on an assert) if `env` is not an attrset if `__structuredAttrs` was set to true
https://github.com/NixOS/nixpkgs/blob/6e987485eb2c77e5dcc5af4e3c70843711ef9251/pkgs/stdenv/generic/make-derivation.nix#L790-L791

That assert is also unreachable now, as the evaluation fails on the `//` operator before this point.

## Steps to reproduce
Evaluate a derivation made with `stdenv.mkDerivation`, where `env` is set to a non-attrset value

## Expected behavior
Not fail evaluation on here

---
GitHub: https://github.com/NixOS/nixpkgs/issues/425858
