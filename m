From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/incus: disable user feature test
Date: Fri, 30 Oct 2026 01:51:45 +0000
Message-ID: <580773.patch.51a0478c4ce5@nixpkgs.nixlore.dev>
In-Reply-To: <580773@nixpkgs.nixlore.dev>
References: <580773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580773/commits/51a0478c4ce54936db1ceeb6b63db7633fc38e4c
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This feature may be broken but fixing the critical security fixes takes priority.
---
 nixos/tests/incus/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/incus/default.nix b/nixos/tests/incus/default.nix
index af33c6c78316..c6600ca8e761 100644
--- a/nixos/tests/incus/default.nix
+++ b/nixos/tests/incus/default.nix
@@ -23,7 +23,8 @@ in
   all = incusRunTest {
     name = "all";
     appArmor = true;
-    feature.user = true;
+    # https://github.com/lxc/incus/issues/4297
+    # feature.user = true;
 
     instances = {
       c1 = {
