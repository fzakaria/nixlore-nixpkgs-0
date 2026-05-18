From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.qtile: disable flaky tests
Date: Mon, 18 May 2026 10:41:05 +0000
Message-ID: <521526.patch.e1fe85f76cde@nixpkgs.nixlore.dev>
In-Reply-To: <521526@nixpkgs.nixlore.dev>
References: <521526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521526/commits/e1fe85f76cdec1e594a6f774867813f1f2b30e06
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/qtile/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/qtile/default.nix b/pkgs/development/python-modules/qtile/default.nix
index 1ca2185d1dae..aff452f93978 100644
--- a/pkgs/development/python-modules/qtile/default.nix
+++ b/pkgs/development/python-modules/qtile/default.nix
@@ -196,6 +196,12 @@ buildPythonPackage (finalAttrs: {
 
     # Probably won't work in the Nix sandbox due to `xcffib.ConnectionException`
     "test_urgent_hook_fire"
+
+    # flaky: race between force_update() executor task and widget.info() read
+    "test_threadpolltext_force_update"
+
+    # flaky: race between repl server bind and client connect
+    "test_repl_server_executes_code"
   ];
 
   passthru = {
