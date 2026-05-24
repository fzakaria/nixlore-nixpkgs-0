From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dnsight: relax cryptography bound
Date: Sun, 24 May 2026 02:57:08 +0000
Message-ID: <523524.patch.91d887cbe81e@nixpkgs.nixlore.dev>
In-Reply-To: <523524@nixpkgs.nixlore.dev>
References: <523524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523524/commits/91d887cbe81e5f0bba83ebc27229ef56e84826a4
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dnsight/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/dnsight/default.nix b/pkgs/development/python-modules/dnsight/default.nix
index f7773a9a68d9..4e70216ef133 100644
--- a/pkgs/development/python-modules/dnsight/default.nix
+++ b/pkgs/development/python-modules/dnsight/default.nix
@@ -32,7 +32,10 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-TirYLziPa1xRm7D54Unl5oVjsnsv6Gl0LRVUXzd9o/E=";
   };
 
-  pythonRelaxDeps = [ "typer" ];
+  pythonRelaxDeps = [
+    "cryptography"
+    "typer"
+  ];
 
   build-system = [
     hatch-vcs
