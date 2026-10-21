From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open-webui: fix makeWrapperArgs
Date: Wed, 21 Oct 2026 02:52:17 +0000
Message-ID: <576653.patch.e31fa554488b@nixpkgs.nixlore.dev>
In-Reply-To: <576653@nixpkgs.nixlore.dev>
References: <576653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576653/commits/e31fa554488bf875148f93f6d62f1ee2a481fbaf
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/open-webui/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/open-webui/package.nix b/pkgs/by-name/op/open-webui/package.nix
index 6125df0212d0..f8479f58d5e3 100644
--- a/pkgs/by-name/op/open-webui/package.nix
+++ b/pkgs/by-name/op/open-webui/package.nix
@@ -239,7 +239,11 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   pythonImportsCheck = [ "open_webui" ];
 
-  makeWrapperArgs = [ "--set FRONTEND_BUILD_DIR ${frontend}/share/open-webui" ];
+  makeWrapperArgs = [
+    "--set"
+    "FRONTEND_BUILD_DIR"
+    "${frontend}/share/open-webui"
+  ];
 
   passthru = {
     tests = {
