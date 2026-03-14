From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] ci: typecheck github-script code
Date: Sat, 14 Mar 2026 16:47:35 +0000
Message-ID: <485846.c4060863961@nixpkgs.nixlore.dev>
In-Reply-To: <485846@nixpkgs.nixlore.dev>
References: <485846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485846#issuecomment-4060863961
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased and added my own commits; here is the range-diff:
```diff
 1:  746095d266ae !  1:  267a06951028 ci/github-script: add TypeScript type checking
@@ ci/github-script/jsconfig.json (new)

  ## ci/github-script/package-lock.json ##
[elided]
  ## ci/github-script/package.json ##
 @@
- {
-   "private": true,
+     "Keep `@actions/artifact` and `bottleneck` in sync with",
+     "`.github/workflows/bot.yml`."
+   ],
 +  "scripts": {
 +    "typecheck": "tsc --project jsconfig.json"
 +  },
    "dependencies": {
-     "@actions/artifact": "2.3.2",
+     "@actions/artifact": "5.0.3",
      "@actions/core": "1.11.1",
      "@actions/github": "6.0.1",
      "bottleneck": "2.19.5",
-     "commander": "14.0.0"
+     "commander": "14.0.3"
 +  },
 +  "devDependencies": {
-+    "@types/node": "^22.0.0",
++    "@types/node": "^24.0.0",
 +    "typescript": "^5.7.0"
    }
  }
 2:  f0b84664d90a =  2:  30386c978ba4 ci/github-script/commits: pass core to dismissReviews
 3:  91edfab9ae17 =  3:  01aa2c3460c8 ci/github-script/commits: declare loop variable
 4:  afe75227384d =  4:  49797bfb740c ci/github-script/bot: fix type errors
 5:  e6b479296697 =  5:  f664e7829611 ci/github-script/reviews: make event parameter optional
 6:  c26c785a567f =  6:  780cce2b0de1 ci/github-script/merge: add defaults for optional parameters
 7:  1227412bb454 =  7:  a07cfc1f25d4 ci/github-script/withRateLimit: suppress Bottleneck type errors
 8:  3972dae9feed =  8:  7dca143bebf3 ci/supportedBranches: replace deprecated module.parent
 9:  061da850a3c8 !  9:  f13e4693c6e4 ci: add typecheck-ci-scripts check
@@ ci/github-script/README.md: Run `./run labels OWNER REPO`, where OWNER is your u
 +nix-build ci -A typecheck-ci-scripts
 +```
 +
-+Or use the `typecheck-ci-scripts` command from the repository's development shell:
++Or use the `typecheck-ci-scripts` command from this folder's development shell:
 +
 +```
-+nix-shell --run typecheck-ci-scripts
++typecheck-ci-scripts
 +```
 +
 +For interactive development, enter `nix-shell` in this directory and run:
@@ ci/github-script/default.nix (new)
 +  # Files from ci/ that are referenced by the scripts
 +  parentFiles = {
 +    "supportedBranches.js" = ../supportedBranches.js;
-+    "supportedSystems.json" = ../supportedSystems.json;
 +  };
 +in
 +runCommand "typecheck-ci-scripts"
 -:  ------------ > 10:  3f1f60cd8d16 ci/supportedBranches: remove unused shebang
 -:  ------------ > 11:  5b95c48771e3 ci/github-script: pin node 24
```
