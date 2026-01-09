From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codecov-cli: fix fetcher now using structured attrs
Date: Fri, 09 Jan 2026 17:23:05 +0000
Message-ID: <478474.patch.06274f0d063a@nixpkgs.nixlore.dev>
In-Reply-To: <478474@nixpkgs.nixlore.dev>
References: <478474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478474/commits/06274f0d063a8250c942296f7488d2c99de6bdf3
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

those environment variables were no longer present.
---
 pkgs/by-name/co/codecov-cli/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/codecov-cli/package.nix b/pkgs/by-name/co/codecov-cli/package.nix
index 9359c5f8734c..fe59d237e9d5 100644
--- a/pkgs/by-name/co/codecov-cli/package.nix
+++ b/pkgs/by-name/co/codecov-cli/package.nix
@@ -18,9 +18,11 @@ python3Packages.buildPythonApplication rec {
       fetchSubmodules = true;
     }).overrideAttrs
       (_: {
-        GIT_CONFIG_COUNT = 1;
-        GIT_CONFIG_KEY_0 = "url.https://github.com/.insteadOf";
-        GIT_CONFIG_VALUE_0 = "git@github.com:";
+        env = {
+          GIT_CONFIG_COUNT = 1;
+          GIT_CONFIG_KEY_0 = "url.https://github.com/.insteadOf";
+          GIT_CONFIG_VALUE_0 = "git@github.com:";
+        };
       });
 
   build-system = with python3Packages; [ setuptools ];
