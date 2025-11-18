From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "protobuf: 32.1 -> 33.0"
Date: Tue, 18 Nov 2025 00:23:20 +0000
Message-ID: <462737.patch.9a1edfaa8eb4@nixpkgs.nixlore.dev>
In-Reply-To: <462737@nixpkgs.nixlore.dev>
References: <462737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462737/commits/9a1edfaa8eb4d4396afc05c58f13636b024a1b6b
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 1ab437d8561bec9706026be67612adebc5454290.

This breaks the use of e.g onnxruntime and tensorflow in the same Python
process, since they now introduce the default systemd protobuf (33) and
the statically linked protobuf in tensorflow (32.1).

This breakage is visible in the frigate tests, which segfault due to this
misalignment.
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3d76761ec997..92c42ad95310 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8240,7 +8240,7 @@ with pkgs;
 
   prospector = callPackage ../development/tools/prospector { };
 
-  protobuf = protobuf_33;
+  protobuf = protobuf_32;
 
   inherit
     ({
