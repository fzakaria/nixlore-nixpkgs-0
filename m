From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/sudo-rs: add sudoedit wrapper
Date: Tue, 26 Aug 2025 08:38:47 +0000
Message-ID: <437055.patch.e6393736cbb7@nixpkgs.nixlore.dev>
In-Reply-To: <437055@nixpkgs.nixlore.dev>
References: <437055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437055/commits/e6393736cbb7f4d122bc971ebc7ca10078f85216
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/sudo-rs.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/security/sudo-rs.nix b/nixos/modules/security/sudo-rs.nix
index 7fa795270b8b..50e50e77b851 100644
--- a/nixos/modules/security/sudo-rs.nix
+++ b/nixos/modules/security/sudo-rs.nix
@@ -286,7 +286,16 @@ in
       in
       {
         sudo = {
-          source = "${lib.getExe cfg.package}";
+          source = lib.getExe cfg.package;
+          inherit
+            owner
+            group
+            setuid
+            permissions
+            ;
+        };
+        sudoedit = {
+          source = lib.getExe' cfg.package "sudoedit";
           inherit
             owner
             group
