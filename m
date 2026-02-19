From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/scripts/hydra_eval_check: drop
Date: Thu, 19 Feb 2026 13:53:30 +0000
Message-ID: <492104.patch.d9fabb08dd45@nixpkgs.nixlore.dev>
In-Reply-To: <492104@nixpkgs.nixlore.dev>
References: <492104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492104/commits/d9fabb08dd45d6a3ef9fdbcc40085e2995a2c5c8
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ancient and seemingly unused. Doesn’t check, e.g. `aarch64-linux`,
`aarch64-darwin`, or even `x86_64-freebsd`.
---
 maintainers/scripts/hydra_eval_check | 13 -------------
 1 file changed, 13 deletions(-)
 delete mode 100755 maintainers/scripts/hydra_eval_check

diff --git a/maintainers/scripts/hydra_eval_check b/maintainers/scripts/hydra_eval_check
deleted file mode 100755
index c8e03424f320..000000000000
--- a/maintainers/scripts/hydra_eval_check
+++ /dev/null
@@ -1,13 +0,0 @@
-#! /bin/sh
-
-# give absolute path of release.nix as argument
-hydra_eval_jobs \
-  --argstr system x86_64-linux \
-  --argstr system i686-linux \
-  --argstr system x86_64-darwin \
-  --argstr system i686-cygwin \
-  --argstr system x86_64-cygwin \
-  --argstr system i686-freebsd \
-  --arg officialRelease false \
-  --arg nixpkgs "{ outPath = builtins.storePath ./. ; rev = 1234; }" \
-  $@
