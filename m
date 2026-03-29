From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] workflows/eval: increase timeout
Date: Sun, 29 Mar 2026 00:19:13 +0000
Message-ID: <504547.patch.3fed96969144@nixpkgs.nixlore.dev>
In-Reply-To: <504547@nixpkgs.nixlore.dev>
References: <504547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504547/commits/3fed96969144cb8776941bbecfcbb6b28369343c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lixPackageSets.lix_2_93.lix seems to need a bit longer on x86_64-linux.

(cherry picked from commit ff444b86a63e5d0c3800abcb9dbb1ea54a03d680)
---
 .github/workflows/eval.yml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
index 389fac3d491b..5fcdc81d273a 100644
--- a/.github/workflows/eval.yml
+++ b/.github/workflows/eval.yml
@@ -154,7 +154,7 @@ jobs:
     # to not interrupt main Eval's compare step.
     continue-on-error: ${{ matrix.version != '' }}
     name: ${{ matrix.system }}${{ matrix.version && format(' @ {0} ({1})', matrix.version, needs.versions.outputs.ciPinBumpCommitShort) || '' }}
-    timeout-minutes: 15
+    timeout-minutes: 20
     steps:
       # This is not supposed to be used and just acts as a fallback.
       # Without swap, when Eval runs OOM, it will fail badly with a
