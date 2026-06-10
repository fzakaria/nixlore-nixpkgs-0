From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nixl: fix by relaxing torch in build-system
Date: Wed, 10 Jun 2026 13:29:31 +0000
Message-ID: <530363.patch.1d32c154bc08@nixpkgs.nixlore.dev>
In-Reply-To: <530363@nixpkgs.nixlore.dev>
References: <530363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530363/commits/1d32c154bc08532837757025681b89efd611e61e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nixl/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/nixl/default.nix b/pkgs/development/python-modules/nixl/default.nix
index a2fb72e2ea57..96eeef4f6033 100644
--- a/pkgs/development/python-modules/nixl/default.nix
+++ b/pkgs/development/python-modules/nixl/default.nix
@@ -40,7 +40,10 @@ buildPythonPackage.override { inherit (nixl) stdenv; } (finalAttrs: {
     substituteInPlace pyproject.toml \
       --replace-fail \
         '"patchelf",' \
-        ""
+        "" \
+      --replace-fail \
+        "torch==2.11.*" \
+        "torch"
   '';
 
   build-system = [
