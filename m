From: "Shivashis Padhi" <shivashispadhi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.deid: Don't strip data files
Date: Sat, 10 Oct 2026 10:58:41 +0000
Message-ID: <572451.patch.b442511b32f5@nixpkgs.nixlore.dev>
In-Reply-To: <572451@nixpkgs.nixlore.dev>
References: <572451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572451/commits/b442511b32f5c9f098a40cebdcb8cb8cb5cf985a
X-GitHub-Login: plant99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/deid/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/deid/default.nix b/pkgs/development/python-modules/deid/default.nix
index 10cd9938b130..be232d479509 100644
--- a/pkgs/development/python-modules/deid/default.nix
+++ b/pkgs/development/python-modules/deid/default.nix
@@ -19,7 +19,8 @@ let
     build-system = [ setuptools ];
 
     dependencies = [ pydicom ];
-
+    # since the package is primarily data files
+    dontStrip = true;
     src = fetchFromGitHub {
       owner = "pydicom";
       repo = "deid-data";
