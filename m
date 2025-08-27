From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytest-shared-session-scope: fix compatibility with pytest-xdist 3.7.0
Date: Wed, 27 Aug 2025 18:32:16 +0000
Message-ID: <437613.patch.66a52db0462c@nixpkgs.nixlore.dev>
In-Reply-To: <437613@nixpkgs.nixlore.dev>
References: <437613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437613/commits/66a52db0462c57a94cac9bb20d62b9c2d401f026
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytest-shared-session-scope/default.nix  | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/pytest-shared-session-scope/default.nix b/pkgs/development/python-modules/pytest-shared-session-scope/default.nix
index 20ce15975c12..eca884496868 100644
--- a/pkgs/development/python-modules/pytest-shared-session-scope/default.nix
+++ b/pkgs/development/python-modules/pytest-shared-session-scope/default.nix
@@ -23,6 +23,12 @@ buildPythonPackage rec {
     hash = "sha256-/26iwaV6E15TWrObIvXE4AipEboe1gv6WYu4BndPtUs=";
   };
 
+  postPatch = ''
+    # https://github.com/StefanBRas/pytest-shared-session-scope/issues/39
+    substituteInPlace src/pytest_shared_session_scope/_scheduler.py \
+      --replace-fail parse_spec_config parse_tx_spec_config
+  '';
+
   build-system = [ hatchling ];
 
   dependencies = [
