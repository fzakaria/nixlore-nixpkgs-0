From: "roconnor" <roconnor@r6.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bitcoin: Remove zlib transistive dependency from bitcoin
Date: Sun, 28 Dec 2025 15:58:49 +0000
Message-ID: <474827.patch.57b26dec73a9@nixpkgs.nixlore.dev>
In-Reply-To: <474827@nixpkgs.nixlore.dev>
References: <474827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474827/commits/57b26dec73a9f26c301322e4ceec0618a51994aa
X-GitHub-Login: roconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The official binaries for bitcoin-core explicitly configure their dependencies to minimize them.
In this commit we remove zlib from the sqlite dependency to stop it propogating to bitcoin.
---
 pkgs/top-level/all-packages.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 276783503a35..6ea6a0e2be14 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12546,6 +12546,9 @@ with pkgs;
 
   bitcoin = qt6Packages.callPackage ../applications/blockchains/bitcoin {
     withGui = true;
+    sqlite = sqlite.override {
+      zlib = null;
+    };
     zeromq = zeromq.override {
       enableCurve = false;
       enableDrafts = false;
