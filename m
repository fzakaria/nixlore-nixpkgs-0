From: "Yiheng He" <yiheng.he@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/isolate: wrap package using binary wrapper
Date: Sun, 27 Sep 2026 00:09:21 +0000
Message-ID: <567288.patch.7ce4ac0ce510@nixpkgs.nixlore.dev>
In-Reply-To: <567288@nixpkgs.nixlore.dev>
References: <567288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567288/commits/7ce4ac0ce510192848e13583f909e693eaea5499
X-GitHub-Login: hey2022
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shell wrappers drop the effective UID when invoked through a setuid
security wrapper, causing isolate to fail with "Must be started as
root".

Use makeBinaryWrapper so the effective UID is preserved while still
setting ISOLATE_CONFIG_FILE.
---
 nixos/modules/security/isolate.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/security/isolate.nix b/nixos/modules/security/isolate.nix
index 5060d43b9d61..365b177bc7ab 100644
--- a/nixos/modules/security/isolate.nix
+++ b/nixos/modules/security/isolate.nix
@@ -31,7 +31,7 @@ let
 
     paths = [ cfg.package ];
 
-    nativeBuildInputs = [ pkgs.makeWrapper ];
+    nativeBuildInputs = [ pkgs.makeBinaryWrapper ];
 
     postBuild = ''
       wrapProgram $out/bin/isolate \
