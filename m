From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mutmut: Enable automatic updates
Date: Thu, 08 Oct 2026 11:54:06 +0000
Message-ID: <571695.patch.98b0f3e87709@nixpkgs.nixlore.dev>
In-Reply-To: <571695@nixpkgs.nixlore.dev>
References: <571695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571695/commits/98b0f3e87709558f86852ae3384d8bdaab6d9f79
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/mutmut/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/mu/mutmut/package.nix b/pkgs/by-name/mu/mutmut/package.nix
index 86ccf1ee3536..cde407251bf3 100644
--- a/pkgs/by-name/mu/mutmut/package.nix
+++ b/pkgs/by-name/mu/mutmut/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchFromGitHub,
+  nix-update-script,
   python3Packages,
 }:
 
@@ -34,6 +35,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   pythonImportsCheck = [ "mutmut" ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Mutation testing system for Python, with a strong focus on ease of use";
     mainProgram = "mutmut";
