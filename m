From: "Kevin Deldycke" <kevin@deldycke.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] pdk-ciel: relax click dependency
Date: Thu, 02 Apr 2026 22:12:02 +0000
Message-ID: <506145.patch.9588af3a7fea@nixpkgs.nixlore.dev>
In-Reply-To: <506145@nixpkgs.nixlore.dev>
References: <506145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506145/commits/9588af3a7feaa3cccf1e20f947d079aed633a1fd
X-GitHub-Login: kdeldycke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdk-ciel/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/pd/pdk-ciel/package.nix b/pkgs/by-name/pd/pdk-ciel/package.nix
index 933acc076a86..e60c4022287f 100644
--- a/pkgs/by-name/pd/pdk-ciel/package.nix
+++ b/pkgs/by-name/pd/pdk-ciel/package.nix
@@ -18,6 +18,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   build-system = [ python3Packages.poetry-core ];
 
+  # ciel pins click<8.5, still in 3.3.0, but only calls the public API of
+  # click: its decorators, Context, the Parameter classes and their errors.
+  pythonRelaxDeps = [ "click" ];
+
   dependencies = with python3Packages; [
     pyyaml
     click
