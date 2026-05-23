From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.obstore: drop removed --mypy-only-local-stub pytest flag
Date: Sat, 23 May 2026 14:04:30 +0000
Message-ID: <523376.patch.3b4851b81763@nixpkgs.nixlore.dev>
In-Reply-To: <523376@nixpkgs.nixlore.dev>
References: <523376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523376/commits/3b4851b81763dc5888d934ed9f942f3138ceb508
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/obstore/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/obstore/default.nix b/pkgs/development/python-modules/obstore/default.nix
index 4776c1a2c09a..9656b7a60eb1 100644
--- a/pkgs/development/python-modules/obstore/default.nix
+++ b/pkgs/development/python-modules/obstore/default.nix
@@ -35,6 +35,12 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-ZOYTGklsla89I1K2sI46AWy2xGfSfBVmnBcbCdSLKkg=";
   };
 
+  # pytest-mypy-plugins 4.0 removed --mypy-only-local-stub
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail '-v --mypy-only-local-stub' '-v'
+  '';
+
   build-system = [
     rustPlatform.maturinBuildHook
     rustPlatform.cargoSetupHook
