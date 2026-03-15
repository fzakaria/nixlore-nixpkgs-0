From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] capnproto: backport security fixes
Date: Sun, 15 Mar 2026 20:46:00 +0000
Message-ID: <500205.patch.989aefc6c093@nixpkgs.nixlore.dev>
In-Reply-To: <500205@nixpkgs.nixlore.dev>
References: <500205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500205/commits/989aefc6c0933b3712c57abd211ef0a8690fccee
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro Jäckel <sandro.jaeckel@gmail.com>
Not-cherry-picked-because: although the update containing these patches is a minor one, it has other changes that would still require regeneration of the generated capnproto code.
---
 pkgs/by-name/ca/capnproto/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/ca/capnproto/package.nix b/pkgs/by-name/ca/capnproto/package.nix
index c308fb66ef7b..c5f5dd8601c3 100644
--- a/pkgs/by-name/ca/capnproto/package.nix
+++ b/pkgs/by-name/ca/capnproto/package.nix
@@ -5,6 +5,7 @@
   pkg-config,
   clangStdenv,
   fetchFromGitHub,
+  fetchpatch2,
   cmake,
   openssl,
   zlib,
@@ -48,6 +49,16 @@ clangStdenv.mkDerivation rec {
     ./fix-libucontext.patch
     # https://github.com/capnproto/capnproto/pull/2410
     ./fix-libatomic.patch
+    # Fix buffer overrun in async readMessage()
+    (fetchpatch2 {
+      url = "https://github.com/capnproto/capnproto/commit/28731820130b3b06a658fa061cfc40a3917bceaa.patch?full_index=1";
+      hash = "sha256-3weH0+ZjmVnUmnaCD3X5u6AykfUdKAFgXxHfzRRTksM=";
+    })
+    # Fix HTTP body size integer overflow bugs
+    (fetchpatch2 {
+      url = "https://github.com/capnproto/capnproto/commit/2744b3c012b4aa3c31cefb61ec656829fa5c0e36.patch?full_index=1";
+      hash = "sha256-OVuphM8w80mS4cgXr14kfuPrflACK/BkZdDySCNWat8=";
+    })
   ];
 
   nativeBuildInputs = [
