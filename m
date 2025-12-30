From: "Wael Nasreddine" <wael.nasreddine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/18] nixos/tests/ncps: Disable analytics on ncps tests
Date: Tue, 30 Dec 2025 22:10:52 +0000
Message-ID: <475423.patch.b6b1f7243596@nixpkgs.nixlore.dev>
In-Reply-To: <475423@nixpkgs.nixlore.dev>
References: <475423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475423/commits/b6b1f72435962f533b0ae2693467e7def07b18a4
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/ncps-storage-s3.nix | 2 ++
 nixos/tests/ncps.nix            | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/nixos/tests/ncps-storage-s3.nix b/nixos/tests/ncps-storage-s3.nix
index 57e23c4e1c9a..c75557114a1b 100644
--- a/nixos/tests/ncps-storage-s3.nix
+++ b/nixos/tests/ncps-storage-s3.nix
@@ -58,6 +58,8 @@ in
       services.ncps = {
         enable = true;
 
+        analytics.reporting.enable = false;
+
         cache = {
           hostName = "ncps";
 
diff --git a/nixos/tests/ncps.nix b/nixos/tests/ncps.nix
index 8de7bb053be1..c2528e55b136 100644
--- a/nixos/tests/ncps.nix
+++ b/nixos/tests/ncps.nix
@@ -31,6 +31,8 @@
       services.ncps = {
         enable = true;
 
+        analytics.reporting.enable = false;
+
         cache = {
           hostName = "ncps";
           secretKeyPath = toString (
