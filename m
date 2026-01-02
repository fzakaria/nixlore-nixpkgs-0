From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.grpclib: enable darwin networking
Date: Fri, 02 Jan 2026 02:43:11 +0000
Message-ID: <476105.patch.07e50c8a1956@nixpkgs.nixlore.dev>
In-Reply-To: <476105@nixpkgs.nixlore.dev>
References: <476105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476105/commits/07e50c8a19565f277dc98b0674d0ecc8ae774d7f
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/grpclib/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/grpclib/default.nix b/pkgs/development/python-modules/grpclib/default.nix
index bb01d67bddf3..675f3f95439e 100644
--- a/pkgs/development/python-modules/grpclib/default.nix
+++ b/pkgs/development/python-modules/grpclib/default.nix
@@ -44,6 +44,8 @@ buildPythonPackage rec {
     certifi
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   pythonImportsCheck = [ "grpclib" ];
 
   meta = {
