From: "0x-xnum" <0x-xnum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.langfuse: fix build by relaxing wrapt dependency
Date: Thu, 23 Jul 2026 18:17:59 +0000
Message-ID: <544949.patch.45368b0f72b0@nixpkgs.nixlore.dev>
In-Reply-To: <544949@nixpkgs.nixlore.dev>
References: <544949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544949/commits/45368b0f72b0e0bb461176035eae0c34ece86325
X-GitHub-Login: 0x-xnum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/langfuse/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/langfuse/default.nix b/pkgs/development/python-modules/langfuse/default.nix
index 4a431ccbfcdb..fe7828b2a256 100644
--- a/pkgs/development/python-modules/langfuse/default.nix
+++ b/pkgs/development/python-modules/langfuse/default.nix
@@ -27,6 +27,10 @@ buildPythonPackage (finalAttrs: {
 
   build-system = [ poetry-core ];
 
+  pythonRelaxDeps = [
+    "wrapt"
+  ];
+
   dependencies = [
     backoff
     httpx
