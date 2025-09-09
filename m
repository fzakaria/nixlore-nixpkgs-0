From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/ifstate: remove initrd default dependencies
Date: Tue, 09 Sep 2025 19:13:51 +0000
Message-ID: <441561.patch.f3f9a71af66b@nixpkgs.nixlore.dev>
In-Reply-To: <441561@nixpkgs.nixlore.dev>
References: <441561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441561/commits/f3f9a71af66bcb79b710821c09c95bc8a73e1dbf
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/ifstate.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/nixos/modules/services/networking/ifstate.nix b/nixos/modules/services/networking/ifstate.nix
index ef4a132ea2ed..f7a8222fdaaa 100644
--- a/nixos/modules/services/networking/ifstate.nix
+++ b/nixos/modules/services/networking/ifstate.nix
@@ -176,6 +176,11 @@ in
           "network.target"
         ];
 
+        unitConfig = {
+          # Avoid default dependencies like "basic.target", which prevents ifstate from starting before luks is unlocked.
+          DefaultDependencies = "no";
+        };
+
         # mount is always available on nixos, avoid adding additional store paths to the closure
         path = [ "/run/wrappers" ];
 
@@ -291,6 +296,11 @@ in
               "network.target"
             ];
 
+            unitConfig = {
+              # Avoid default dependencies like "basic.target", which prevents ifstate from starting before luks is unlocked.
+              DefaultDependencies = "no";
+            };
+
             # mount is always available on nixos, avoid adding additional store paths to the closure
             # https://github.com/NixOS/nixpkgs/blob/2b8e2457ebe576ebf41ddfa8452b5b07a8d493ad/nixos/modules/system/boot/systemd/initrd.nix#L550-L551
             path = [
