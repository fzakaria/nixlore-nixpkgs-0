From: "Nicolai Weitkemper" <kontakt@nicolaiweitkemper.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aw-core: use peewee 3
Date: Thu, 22 Oct 2026 10:15:13 +0000
Message-ID: <577270.patch.2afcf836f157@nixpkgs.nixlore.dev>
In-Reply-To: <577270@nixpkgs.nixlore.dev>
References: <577270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577270/commits/2afcf836f157a582d0fcdf5a665b81bf1a7454f2
X-GitHub-Login: NicoWeio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aw-core requires peewee 3.*, so use the existing peewee_3 package instead of the default peewee 4.

Validated as part of nix-build -A aw-qt --no-out-link: 156 aw-core tests passed, 2 skipped.

Assisted-by: Codex (GPT-6.1 Sol)
---
 pkgs/development/python-modules/aw-core/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aw-core/default.nix b/pkgs/development/python-modules/aw-core/default.nix
index 4bad16b4d458..1dcf31353cee 100644
--- a/pkgs/development/python-modules/aw-core/default.nix
+++ b/pkgs/development/python-modules/aw-core/default.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   poetry-core,
   jsonschema,
-  peewee,
+  peewee_3,
   platformdirs,
   iso8601,
   rfc3339-validator,
@@ -36,7 +36,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     jsonschema
-    peewee
+    peewee_3
     platformdirs
     iso8601
     rfc3339-validator
