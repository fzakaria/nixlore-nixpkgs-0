From: "kinnrai" <me@kinnrai.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains.pycharm{-oss}: fix Darwin build
Date: Mon, 21 Sep 2026 13:45:20 +0000
Message-ID: <565554.patch.fedb6b38e98e@nixpkgs.nixlore.dev>
In-Reply-To: <565554@nixpkgs.nixlore.dev>
References: <565554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565554/commits/fedb6b38e98eee2d3268f736d33b200573cd86b3
X-GitHub-Login: kinnrai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/jetbrains/ides/pycharm-oss.nix | 2 +-
 pkgs/applications/editors/jetbrains/ides/pycharm.nix     | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/ides/pycharm-oss.nix b/pkgs/applications/editors/jetbrains/ides/pycharm-oss.nix
index ff7628853bd8..bb7cc1b93f0b 100644
--- a/pkgs/applications/editors/jetbrains/ides/pycharm-oss.nix
+++ b/pkgs/applications/editors/jetbrains/ides/pycharm-oss.nix
@@ -55,7 +55,7 @@ jetbrains.mkJetBrainsProduct {
   product = "PyCharm Open Source";
   productShort = "PyCharm";
 
-  nativeBuildInputs = [
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     # keep-sorted start
     jetbrains.cythonDebugSpeedupsHook
     python3
diff --git a/pkgs/applications/editors/jetbrains/ides/pycharm.nix b/pkgs/applications/editors/jetbrains/ides/pycharm.nix
index b47fa3e6fa30..70806a3004ae 100644
--- a/pkgs/applications/editors/jetbrains/ides/pycharm.nix
+++ b/pkgs/applications/editors/jetbrains/ides/pycharm.nix
@@ -51,7 +51,7 @@ jetbrains.mkJetBrainsProduct {
     else
       null;
 
-  nativeBuildInputs = [
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     # keep-sorted start
     jetbrains.cythonDebugSpeedupsHook
     python3
