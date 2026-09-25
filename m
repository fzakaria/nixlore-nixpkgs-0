From: "Arthur Azevedo de Amorim" <arthur.aa@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocqPackages.deriving: enable for Rocq 9.2
Date: Fri, 25 Sep 2026 01:16:38 +0000
Message-ID: <566692.patch.e8aa8e883300@nixpkgs.nixlore.dev>
In-Reply-To: <566692@nixpkgs.nixlore.dev>
References: <566692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566692/commits/e8aa8e883300fac935266f0627b2fbe9e1ab7fbf
X-GitHub-Login: arthuraa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 0.2.2, 0.2.1 and 0.2.0 cases were subsumed by the 0.2.3 one and
could never be selected; drop them.

Co-Authored-By: Claude Opus 5 (1M context) <noreply@anthropic.com>
---
 pkgs/development/rocq-modules/deriving/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/rocq-modules/deriving/default.nix b/pkgs/development/rocq-modules/deriving/default.nix
index 5a1614e7414c..fa5a2b60718d 100644
--- a/pkgs/development/rocq-modules/deriving/default.nix
+++ b/pkgs/development/rocq-modules/deriving/default.nix
@@ -26,10 +26,7 @@ mkCoqDerivation {
     lib.switch
       [ coq.coq-version ssreflect.version ]
       [
-        (case (range "8.17" "9.1") (range "2.0.0" "2.5.0") "0.2.3")
-        (case (range "8.17" "9.1") (range "2.0.0" "2.5.0") "0.2.2")
-        (case (range "8.17" "9.0") (range "2.0.0" "2.3.0") "0.2.1")
-        (case (range "8.17" "8.20") (range "2.0.0" "2.2.0") "0.2.0")
+        (case (range "8.17" "9.2") (range "2.0.0" "2.6.0") "0.2.3")
         (case (range "8.11" "8.20") (isLe "2.0.0") "0.1.1")
       ]
       null;
