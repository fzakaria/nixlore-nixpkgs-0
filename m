From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coqPackages.coq-hammer: enable for Coq 9.0
Date: Wed, 08 Oct 2025 11:51:49 +0000
Message-ID: <449881.patch.989e6b1923fe@nixpkgs.nixlore.dev>
In-Reply-To: <449881@nixpkgs.nixlore.dev>
References: <449881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449881/commits/989e6b1923fe2c651525b34e25ccacfa0ffa986e
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../coq-modules/coq-hammer/tactics.nix        | 28 ++++++-------------
 1 file changed, 8 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/coq-modules/coq-hammer/tactics.nix b/pkgs/development/coq-modules/coq-hammer/tactics.nix
index e382d93a906a..163ed94eb5e6 100644
--- a/pkgs/development/coq-modules/coq-hammer/tactics.nix
+++ b/pkgs/development/coq-modules/coq-hammer/tactics.nix
@@ -9,32 +9,20 @@
 let
   owner = "lukaszcz";
   repo = "coqhammer";
+  case = case: out: { inherit case out; };
   defaultVersion =
 
     lib.switch coq.coq-version [
-      {
-        case = "8.20";
-        out = "1.3.2+8.20";
-      }
-      {
-        case = "8.19";
-        out = "1.3.2+8.19";
-      }
-      {
-        case = "8.18";
-        out = "1.3.2+8.18";
-      }
-      {
-        case = "8.17";
-        out = "1.3.2+8.17";
-      }
-      {
-        case = "8.16";
-        out = "1.3.2+8.16";
-      }
+      (case "9.0" "1.3.2+9.0")
+      (case "8.20" "1.3.2+8.20")
+      (case "8.19" "1.3.2+8.19")
+      (case "8.18" "1.3.2+8.18")
+      (case "8.17" "1.3.2+8.17")
+      (case "8.16" "1.3.2+8.16")
     ] null;
 
   release = {
+    "1.3.2+9.0".sha256 = "sha256-/UHtK9fjpHTbra4/Cnsjt8fg1fvxx7U6kGjQPm15NwM=";
     "1.3.2+8.20".sha256 = "sha256-RuX2aInSjwebs/aEOoisNxqcIPqDA2kWehN9tFYqOx4=";
     "1.3.2+8.19".sha256 = "sha256-Zd7piAWlKPAZKEz7HVWxhnzOLbA/eR9C/E0T298MJVY=";
     "1.3.2+8.18".sha256 = "sha256-D+tQ+1YrSbbqc54U5UlxW1Hhly49TB2pu1LEPL2Eo64=";
