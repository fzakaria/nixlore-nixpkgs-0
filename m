From: "remix7531" <131352678+remix7531@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocqPackages.coqprime: support Rocq 9.2
Date: Fri, 23 Oct 2026 22:34:45 +0000
Message-ID: <578077.patch.a3bf8d5278e1@nixpkgs.nixlore.dev>
In-Reply-To: <578077@nixpkgs.nixlore.dev>
References: <578077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578077/commits/a3bf8d5278e164220d3208d95858414bc34774f2
X-GitHub-Login: remix7531
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rocq 9.2 defaults to v9.2u, the latest upstream release. It replaces
coqprime's own GZnZ and Zmod with the Stdlib equivalents, so v9.2 is
listed as well for users who still import Coqprime.elliptic.GZnZ.
---
 pkgs/development/rocq-modules/coqprime/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/rocq-modules/coqprime/default.nix b/pkgs/development/rocq-modules/coqprime/default.nix
index 8d60bb51d0ad..e00862998821 100644
--- a/pkgs/development/rocq-modules/coqprime/default.nix
+++ b/pkgs/development/rocq-modules/coqprime/default.nix
@@ -14,6 +14,10 @@ mkCoqDerivation {
   defaultVersion =
     with lib.versions;
     lib.switch coq.coq-version [
+      {
+        case = isEq "9.2";
+        out = "9.2u";
+      }
       {
         case = range "8.20" "9.1";
         out = "8.20";
@@ -40,6 +44,8 @@ mkCoqDerivation {
       }
     ] null;
 
+  release."9.2u".hash = "sha256-qV38lKk72nM3YzHVDkdZF0KhwKxwCRhvpk2XOE1Ufyo=";
+  release."9.2".hash = "sha256-+OcjTTNxNrmzLXMi9Rp3HuT086d3dF+0YgBXou2/DRQ=";
   release."8.20".hash = "sha256-bwQPgxCVm6iFRJjNplPtUJqRfr6vXPaWs7OxLNnMjs8=";
   release."8.18".hash = "sha256-KObBEYerWhIStmq90G3vs9K5LUEOfB2SPxirwLiWQ6E=";
   release."8.17".hash = "sha256-D878t/PijVCopRKHYqfwdNvt3arGlI8yxbK/vI6qZUY=";
