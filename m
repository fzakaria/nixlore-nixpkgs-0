From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.drf-spectacular-sidecar: stop the churn on automated no-op updates
Date: Thu, 15 Oct 2026 11:25:39 +0000
Message-ID: <574417.patch.c403496a8865@nixpkgs.nixlore.dev>
In-Reply-To: <574417@nixpkgs.nixlore.dev>
References: <574417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574417/commits/c403496a8865bdb8459ce20be0fbbf82790514af
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/drf-spectacular-sidecar/default.nix         | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/drf-spectacular-sidecar/default.nix b/pkgs/development/python-modules/drf-spectacular-sidecar/default.nix
index 89ce29b5274a..db103ec2fe5c 100644
--- a/pkgs/development/python-modules/drf-spectacular-sidecar/default.nix
+++ b/pkgs/development/python-modules/drf-spectacular-sidecar/default.nix
@@ -8,6 +8,9 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "drf-spectacular-sidecar";
+  # Upstream does automated monthly releases even if there are no changes at all
+  # https://github.com/tfranzel/drf-spectacular-sidecar/issues/17
+  # nixpkgs-update: no auto update
   version = "2026.9.1";
   pyproject = true;
 
