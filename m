From: "dfjay" <mail@dfjay.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] samplicator: fix build with clang
Date: Wed, 11 Nov 2026 20:07:34 +0000
Message-ID: <586886.patch.e708fa9224c7@nixpkgs.nixlore.dev>
In-Reply-To: <586886@nixpkgs.nixlore.dev>
References: <586886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586886/commits/e708fa9224c7d62af875f17be01f950510c82303
X-GitHub-Login: dfjay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Autoconf 2.73 prefers C23, in which clang rejects the old-style (K&R)
function definitions used throughout the source. Build with -std=gnu17.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/sa/samplicator/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/sa/samplicator/package.nix b/pkgs/by-name/sa/samplicator/package.nix
index e6915b46bffe..4c756642850a 100644
--- a/pkgs/by-name/sa/samplicator/package.nix
+++ b/pkgs/by-name/sa/samplicator/package.nix
@@ -18,6 +18,9 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "0fv5vldmwd6qrdv2wkk946dk9rn9nrv3c84ldvvqqn1spxfzgirm";
   };
 
+  # clang rejects old-style function definitions in C23
+  env.NIX_CFLAGS_COMPILE = "-std=gnu17";
+
   meta = {
     description = "Send copies of (UDP) datagrams to multiple receivers";
     homepage = "https://github.com/sleinen/samplicator/";
