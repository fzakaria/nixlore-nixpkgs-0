From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] systemd: add predictable-interface-names tests
Date: Sat, 14 Nov 2026 15:28:07 +0000
Message-ID: <588236.patch.5eb7663e328d@nixpkgs.nixlore.dev>
In-Reply-To: <588236@nixpkgs.nixlore.dev>
References: <588236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588236/commits/5eb7663e328d9104e8137b4bd2bcb87d666d2e03
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These caught bugs that previously went unnoticed and thus belong in this
set of tests.
---
 pkgs/os-specific/linux/systemd/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index ea125ddd643f..c97877127db2 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -804,6 +804,12 @@ stdenv.mkDerivation (finalAttrs: {
           systemd-repart-factory-reset
           ;
       }
+      // {
+        inherit (prefixTests "predictable-interface-names")
+          predictable-interface-names-predictableNetworkd
+          predictable-interface-names-unpredictableNetworkd
+          ;
+      }
       // {
         inherit (nixosTests)
           simple-vm
