From: "Guillaume Fournier" <me@guif.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixoscope: add checks
Date: Tue, 10 Mar 2026 08:29:16 +0000
Message-ID: <498483.patch.6a6ed7d4d748@nixpkgs.nixlore.dev>
In-Reply-To: <498483@nixpkgs.nixlore.dev>
References: <498483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498483/commits/6a6ed7d4d748faba063adcc0f40dca30a9592c61
X-GitHub-Login: giomf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixoscope/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/ni/nixoscope/package.nix b/pkgs/by-name/ni/nixoscope/package.nix
index 82bd635678ab..6da08f36c85b 100644
--- a/pkgs/by-name/ni/nixoscope/package.nix
+++ b/pkgs/by-name/ni/nixoscope/package.nix
@@ -23,6 +23,16 @@ python3Packages.buildPythonPackage {
     graphviz
   ];
 
+  nativeCheckInputs = with python3Packages; [
+    unittestCheckHook
+  ];
+
+  unittestFlags = [
+    "-s"
+    "tests"
+    "-v"
+  ];
+
   meta = {
     description = "Visualize dependencies between NixOS modules";
     homepage = "https://github.com/giomf/NixoScope";
