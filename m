From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-annex: support bup 0.34
Date: Fri, 02 Oct 2026 05:18:14 +0000
Message-ID: <569300.patch.ae18ed52cfbb@nixpkgs.nixlore.dev>
In-Reply-To: <569300@nixpkgs.nixlore.dev>
References: <569300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569300/commits/ae18ed52cfbba1bbd4246d6b18118bf97e3451b8
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/haskell-modules/configuration-common.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index c14aa1ebb93f..538fa0212d03 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -685,6 +685,15 @@ with haskellLib;
         # TODO(@sternenseemann): submit upstreamable patch resolving this
         # (this should be possible by also taking PREFIX into account).
         ./patches/git-annex-no-usr-prefix.patch
+        (fetchpatch {
+          name = "support-bup-0.34.patch";
+          url = "http://source.git-annex.branchable.com/?p=source.git;a=patch;h=0b0bd012976b20b3857d532f00a1fc7a9bab12a3";
+          excludes = [
+            "CHANGELOG"
+            "doc/bugs/support_new_bup_version.mdwn"
+          ];
+          hash = "sha256-d/PII/daPkevjqqx73iPUFnN+FyeCtzk2+QaAZi4FLo=";
+        })
       ];
 
       postPatch = ''
