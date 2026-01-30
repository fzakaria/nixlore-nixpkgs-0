From: =?utf-8?q?Th=C3=A9o_Zimmermann?= <theo.zimmermann@telecom-paris.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] coqPackages_9_0.unicoq: init at 1.6-8.20
Date: Fri, 30 Jan 2026 14:56:10 +0000
Message-ID: <485359.patch.b6950cbdf395@nixpkgs.nixlore.dev>
In-Reply-To: <485359@nixpkgs.nixlore.dev>
References: <485359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485359/commits/b6950cbdf3955fb38d6fc74a7fa3bd8960097e3a
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/unicoq/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/coq-modules/unicoq/default.nix b/pkgs/development/coq-modules/unicoq/default.nix
index aa9a84ac8315..401015b89dec 100644
--- a/pkgs/development/coq-modules/unicoq/default.nix
+++ b/pkgs/development/coq-modules/unicoq/default.nix
@@ -12,11 +12,16 @@ mkCoqDerivation {
   defaultVersion =
     with lib.versions;
     lib.switch coq.version [
+      {
+        case = range "8.20" "9.0";
+        out = "1.6-8.20";
+      }
       {
         case = range "8.19" "8.19";
-        out = "1.6-${coq.coq-version}";
+        out = "1.6-8.19";
       }
     ] null;
+  release."1.6-8.20".sha256 = "sha256-zne9LB0lGdqUfrBe8cDK8fwuxfBDFU4PqNlt9nl7rNI=";
   release."1.6-8.19".sha256 = "sha256-fDk60B8AzJwiemxHGgWjNu6PTu6NcJoI9uK7Ww2AT14=";
   releaseRev = v: "v${v}";
   mlPlugin = true;
