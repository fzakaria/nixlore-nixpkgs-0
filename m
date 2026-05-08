From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] world-wall-clock: skip test requiring real tty
Date: Fri, 08 May 2026 05:09:46 +0000
Message-ID: <517922.patch.dc700c3d917c@nixpkgs.nixlore.dev>
In-Reply-To: <517922@nixpkgs.nixlore.dev>
References: <517922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517922/commits/dc700c3d917cb636e47085ec9dff2cd144fe1b37
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/world-wall-clock/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/wo/world-wall-clock/package.nix b/pkgs/by-name/wo/world-wall-clock/package.nix
index d8b6b48a9868..ce3ffd2985c8 100644
--- a/pkgs/by-name/wo/world-wall-clock/package.nix
+++ b/pkgs/by-name/wo/world-wall-clock/package.nix
@@ -32,6 +32,11 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
   enabledTestPaths = [ "tests/*" ];
 
+  disabledTests = [
+    # requires real tty
+    "test_run_app"
+  ];
+
   meta = {
     description = "TUI application that provides a multi-timezone graphical clock in a terminal environment";
     homepage = "https://github.com/ddelabru/world-wall-clock";
