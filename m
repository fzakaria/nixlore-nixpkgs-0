From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.kaggle: fix build on darwin
Date: Thu, 13 Aug 2026 10:43:47 +0000
Message-ID: <552239.patch.d8923d3639b9@nixpkgs.nixlore.dev>
In-Reply-To: <552239@nixpkgs.nixlore.dev>
References: <552239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552239/commits/d8923d3639b9d695f9dd713961582774a2575656
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kaggle/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/kaggle/default.nix b/pkgs/development/python-modules/kaggle/default.nix
index d336af199da2..78017f8055a5 100644
--- a/pkgs/development/python-modules/kaggle/default.nix
+++ b/pkgs/development/python-modules/kaggle/default.nix
@@ -69,6 +69,8 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "kaggle" ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Official Kaggle CLI";
     mainProgram = "kaggle";
