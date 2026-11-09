From: "thomasjm" <tom@codedown.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mkBinaryCache: fix read-only filesystem error on Nix 2.35
Date: Mon, 09 Nov 2026 20:47:53 +0000
Message-ID: <585684.patch.fcc282aecce3@nixpkgs.nixlore.dev>
In-Reply-To: <585684@nixpkgs.nixlore.dev>
References: <585684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585684/commits/fcc282aecce32dc9300beb5bb085b01679784fe4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e6056f0d0bd4863027448909b1a8f319be784302)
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
