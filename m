From: "LorenzBischof" <1837725+LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freeswitch: fix build with glibc 2.44
Date: Wed, 18 Nov 2026 22:28:30 +0000
Message-ID: <590125.patch.06714456af09@nixpkgs.nixlore.dev>
In-Reply-To: <590125@nixpkgs.nixlore.dev>
References: <590125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590125/commits/06714456af09b735dcf0ce4571855a5fa2e6b5af
X-GitHub-Login: LorenzBischof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/fr/freeswitch/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/fr/freeswitch/package.nix b/pkgs/by-name/fr/freeswitch/package.nix
index f8a2d2e02dc9..fca7d3cf288c 100644
--- a/pkgs/by-name/fr/freeswitch/package.nix
+++ b/pkgs/by-name/fr/freeswitch/package.nix
@@ -161,6 +161,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   env = {
     NIX_CFLAGS_COMPILE = toString [
+      # Make ldns use stdbool.h instead of redefining _Bool, breaking glibc's assert.h.
+      # https://github.com/NLnetLabs/ldns/blob/1.9.2/ldns/common.h.in
+      "-DHAVE_STDBOOL_H=1"
       "-Wno-error"
       # https://github.com/signalwire/freeswitch/issues/2495
       "-Wno-incompatible-pointer-types"
