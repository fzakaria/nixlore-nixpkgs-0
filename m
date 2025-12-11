From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.unittestCheckHook: assign unittestCheckPhase to installCheckPhase
Date: Thu, 11 Dec 2025 04:05:37 +0000
Message-ID: <469804.patch.e55131e6963c@nixpkgs.nixlore.dev>
In-Reply-To: <469804@nixpkgs.nixlore.dev>
References: <469804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469804/commits/e55131e6963c4796e1ce284ded5b07b46c7c9655
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Simplify implementation and ensure that
pre/postInstallCheck only run once.
---
 .../interpreters/python/hooks/unittest-check-hook.sh            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/hooks/unittest-check-hook.sh b/pkgs/development/interpreters/python/hooks/unittest-check-hook.sh
index 0fa8ee5203f6..897df721d2cf 100644
--- a/pkgs/development/interpreters/python/hooks/unittest-check-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/unittest-check-hook.sh
@@ -22,5 +22,5 @@ unittestCheckPhase() {
 
 if [[ -z "${dontUseUnittestCheck-}" ]] && [[ -z "${installCheckPhase-}" ]]; then
     echo "Using unittestCheckPhase"
-    appendToVar preDistPhases unittestCheckPhase
+    installCheckPhase=unittestCheckPhase
 fi
