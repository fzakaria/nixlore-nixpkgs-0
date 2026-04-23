From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kitty: fix build in Darwin sandbox
Date: Thu, 23 Apr 2026 18:13:11 +0000
Message-ID: <512855.patch.559bc6b969b8@nixpkgs.nixlore.dev>
In-Reply-To: <512855@nixpkgs.nixlore.dev>
References: <512855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512855/commits/559bc6b969b89fdf50218ef31f3a7ce714cada87
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kitty/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ki/kitty/package.nix b/pkgs/by-name/ki/kitty/package.nix
index b993a6140ac5..b2b8dfb9daac 100644
--- a/pkgs/by-name/ki/kitty/package.nix
+++ b/pkgs/by-name/ki/kitty/package.nix
@@ -216,6 +216,8 @@ buildPythonApplication rec {
 
   # skip failing tests due to darwin sandbox
   preCheck = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace kitty_tests/check_build.py \
+      --replace test_macos_dictation_forwarding no_test_macos_dictation_forwarding
 
     substituteInPlace kitty_tests/file_transmission.py \
       --replace test_transfer_send dont_test_transfer_send
