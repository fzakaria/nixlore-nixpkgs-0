From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.prometheus-client: add nix-update-script
Date: Thu, 28 May 2026 04:52:07 +0000
Message-ID: <525109.patch.08f0eaf008bf@nixpkgs.nixlore.dev>
In-Reply-To: <525109@nixpkgs.nixlore.dev>
References: <525109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525109/commits/08f0eaf008bfbc4981231bb47997b1a1a6676659
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/prometheus-client/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/prometheus-client/default.nix b/pkgs/development/python-modules/prometheus-client/default.nix
index 3bd55cbb67cd..e96919cfc85f 100644
--- a/pkgs/development/python-modules/prometheus-client/default.nix
+++ b/pkgs/development/python-modules/prometheus-client/default.nix
@@ -8,6 +8,7 @@
   twisted,
   pytest-benchmark,
   pytestCheckHook,
+  nix-update-script,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -45,6 +46,8 @@ buildPythonPackage (finalAttrs: {
     "test_instance_ip_grouping_key"
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Prometheus instrumentation library for Python applications";
     homepage = "https://github.com/prometheus/client_python";
