From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phart: fix build
Date: Tue, 24 Mar 2026 02:31:56 +0000
Message-ID: <502904.patch.0386199dda94@nixpkgs.nixlore.dev>
In-Reply-To: <502904@nixpkgs.nixlore.dev>
References: <502904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502904/commits/0386199dda945567c2d8cd0080766f12c7c54bef
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/phart/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/phart/default.nix b/pkgs/development/python-modules/phart/default.nix
index 44b60a3f7680..23e5d60fc0f2 100644
--- a/pkgs/development/python-modules/phart/default.nix
+++ b/pkgs/development/python-modules/phart/default.nix
@@ -53,6 +53,8 @@ buildPythonPackage rec {
     pydot
   ];
 
+  pytestFlags = [ "-Wignore::DeprecationWarning" ];
+
   pythonImportsCheck = [
     "phart"
   ];
