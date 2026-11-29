From: "LorenzBischof" <1837725+LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] freeswitch: fix build with glibc 2.44
Date: Sun, 29 Nov 2026 14:40:24 +0000
Message-ID: <595060.patch.46082fe2eeee@nixpkgs.nixlore.dev>
In-Reply-To: <595060@nixpkgs.nixlore.dev>
References: <595060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595060/commits/46082fe2eeee835fdae3219133a5aadce02108f9
X-GitHub-Login: ZackaryLoevseth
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
