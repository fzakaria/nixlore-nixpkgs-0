From: "Olauge-Secret" <olaguesantiago725@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant: pin python-roborock to 4.15.0 for 2026.2.x compatibility
Date: Mon, 16 Mar 2026 15:01:53 +0000
Message-ID: <500419.patch.1ded7385ea28@nixpkgs.nixlore.dev>
In-Reply-To: <500419@nixpkgs.nixlore.dev>
References: <500419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500419/commits/1ded7385ea280b1a17a4c9ff13af51114d569936
X-GitHub-Login: Olauge-Secret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python-roborock >= 4.16.0 introduced breaking API changes
(fan_power_options renamed to fan_speed_options) that require
home-assistant >= 2026.3.0. Since home-assistant is currently at
2026.2.3, pin python-roborock to 4.15.0 which is the last compatible
version.

Also pins pyrate-limiter to 3.9.0 for this override, as
python-roborock 4.15.0 requires pyrate-limiter >= 3.7.0, < 4.

Resolves #500395
---
 pkgs/servers/home-assistant/default.nix | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 0248e3c6612d..a8ca2520725d 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -160,6 +160,29 @@ let
         };
       });
 
+      # Pinned due to API changes in python-roborock >= 4.16.0 that require
+      # home-assistant >= 2026.3.0 (fan_power_options renamed to fan_speed_options)
+      python-roborock = super.python-roborock.overridePythonAttrs (oldAttrs: rec {
+        version = "4.15.0";
+        src = fetchFromGitHub {
+          inherit (oldAttrs.src) owner repo;
+          tag = "v${version}";
+          hash = "sha256-M1LAAQRzJkVQKHin/SUEEVVgFKFCbYbZ2NZ8vSwT+1Y=";
+        };
+        dependencies = (lib.filter (dep: (dep.pname or "") != "pyrate-limiter") (oldAttrs.dependencies or [ ])) ++ [
+          (super.pyrate-limiter.overridePythonAttrs (old: rec {
+            version = "3.9.0";
+            src = fetchFromGitHub {
+              owner = "vutran1710";
+              repo = "PyrateLimiter";
+              tag = "v${version}";
+              hash = "sha256-CAN3OWxXQaAzrh2q6z0OxPs4i02L/g2ISYFdUMHsHpg=";
+            };
+            build-system = [ self.poetry-core ];
+          }))
+        ];
+      });
+
       py-madvr2 = super.py-madvr2.overridePythonAttrs (oldAttrs: rec {
         version = "1.6.40";
         src = fetchFromGitHub {
