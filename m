From: "genga" <genga898@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pq-cli: 1.0.2-unstable-2025-04-10 -> 1.0.4
Date: Wed, 10 Jun 2026 16:06:34 +0000
Message-ID: <530416.patch.d68ab3b18606@nixpkgs.nixlore.dev>
In-Reply-To: <530416@nixpkgs.nixlore.dev>
References: <530416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530416/commits/d68ab3b186068d5ede590ee65eb97e6ae0674415
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pq/pq-cli/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pq/pq-cli/package.nix b/pkgs/by-name/pq/pq-cli/package.nix
index 6869efac89ad..df173f7d1684 100644
--- a/pkgs/by-name/pq/pq-cli/package.nix
+++ b/pkgs/by-name/pq/pq-cli/package.nix
@@ -7,17 +7,18 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "pq-cli";
-  version = "1.0.2-unstable-2025-04-10";
+  version = "1.0.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rr-";
     repo = "pq-cli";
-    rev = "7790e52a6d3c0f6fbaf45f581f0fb98f78247af6";
-    hash = "sha256-lRvjSOhEAur8dhrtpGb89BMD3o6/E1aJjyp+G4xZDnQ=";
+    tag = finalAttrs.version;
+    hash = "sha256-QpHNN+rZwhZ45kY4/Czm0iJp/n6yx4ukcjSjpco5yKE=";
   };
 
   build-system = with python3Packages; [
+    hatchling
     setuptools
     poetry-core
   ];
@@ -39,7 +40,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   meta = {
     description = "Progress Quest: the CLI edition";
     homepage = "https://github.com/rr-/pq-cli";
-    changelog = "https://github.com/rr-/pq-cli/releases/tag/${finalAttrs.version}";
+    changelog = "https://github.com/rr-/pq-cli/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ genga898 ];
     mainProgram = "pqcli";
