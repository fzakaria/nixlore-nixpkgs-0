From: "Matteo Pacini" <m+github@matteopacini.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant: pin psutil to 7.1.2
Date: Wed, 04 Mar 2026 20:54:25 +0000
Message-ID: <496693.patch.c26cf2d4a4d9@nixpkgs.nixlore.dev>
In-Reply-To: <496693@nixpkgs.nixlore.dev>
References: <496693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496693/commits/c26cf2d4a4d9906e6cd83c43b7c5e2773700bb9c
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream Home Assistant manifest requires psutil==7.1.2.
psutil 7.2.x removed named tuples (sbattery, sdiskusage, etc.) from
psutil._common, breaking the systemmonitor component at runtime.

Pin psutil within the Home Assistant Python environment to prevent
breakage when the global psutil is updated past 7.1.x. Also restore
the 7.1.x test configuration since 7.2.x moved tests from
psutil/tests/ to tests/.

Resolves #496133
---
 pkgs/servers/home-assistant/default.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 706a3ff038b9..3311f05e960f 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -162,6 +162,23 @@ let
         };
       });
 
+      # Pinned due to API changes in psutil 7.2.x that removed named tuples from psutil._common
+      psutil = super.psutil.overridePythonAttrs (oldAttrs: rec {
+        version = "7.1.2";
+        src = fetchFromGitHub {
+          inherit (oldAttrs.src) owner repo;
+          tag = "release-${version}";
+          hash = "sha256-LyGnLrq+SzCQmz8/P5DOugoNEyuH0IC7uIp8UAPwH0U=";
+        };
+        # Restore test configuration compatible with 7.1.x
+        # (psutil 7.2.x moved tests from psutil/tests/ to tests/)
+        nativeCheckInputs = [ super.pytestCheckHook ];
+        enabledTestPaths = [
+          "${placeholder "out"}/${super.python.sitePackages}/psutil/tests/test_system.py"
+        ];
+        preCheck = "";
+      });
+
       py-madvr2 = super.py-madvr2.overridePythonAttrs (oldAttrs: rec {
         version = "1.6.40";
         src = fetchFromGitHub {
