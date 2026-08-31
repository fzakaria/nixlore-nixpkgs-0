From: "thomasjm" <tom@codedown.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mkBinaryCache: fix read-only filesystem error on Nix 2.35
Date: Mon, 31 Aug 2026 23:01:34 +0000
Message-ID: <558611.patch.e6056f0d0bd4@nixpkgs.nixlore.dev>
In-Reply-To: <558611@nixpkgs.nixlore.dev>
References: <558611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558611/commits/e6056f0d0bd4863027448909b1a8f319be784302
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/binary-cache/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/binary-cache/default.nix b/pkgs/build-support/binary-cache/default.nix
index 0ef27887820a..fcdf04ab5a5b 100644
--- a/pkgs/build-support/binary-cache/default.nix
+++ b/pkgs/build-support/binary-cache/default.nix
@@ -52,6 +52,7 @@ stdenv.mkDerivation {
 
     # These directories must exist, or Nix might try to create them in LocalBinaryCacheStore::init(),
     # which fails if mounted read-only
+    mkdir $out/build-trace-v2 # For Nix >= 2.35
     mkdir $out/realisations
     mkdir $out/debuginfo
     mkdir $out/log
