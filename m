From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.keras: mark broken due to tensorflow
Date: Sun, 24 Aug 2025 21:11:53 +0000
Message-ID: <436579.patch.3a7a431d87d2@nixpkgs.nixlore.dev>
In-Reply-To: <436579@nixpkgs.nixlore.dev>
References: <436579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436579/commits/3a7a431d87d2978d3a3fe71b672dd2e26e809adc
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/keras/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/keras/default.nix b/pkgs/development/python-modules/keras/default.nix
index 93f8a3a14784..a1aa7438c423 100644
--- a/pkgs/development/python-modules/keras/default.nix
+++ b/pkgs/development/python-modules/keras/default.nix
@@ -214,5 +214,7 @@ buildPythonPackage rec {
     changelog = "https://github.com/keras-team/keras/releases/tag/v${version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ GaetanLepage ];
+    # Not yet released for tensorflow >= 2.20.0
+    broken = lib.versionAtLeast tensorflow.version "2.20";
   };
 }
