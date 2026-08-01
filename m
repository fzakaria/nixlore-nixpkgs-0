From: "Mauricio Collares" <mauricio@collares.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lcalc: fix build
Date: Sat, 01 Aug 2026 12:55:12 +0000
Message-ID: <548082.patch.e008a8fd7bda@nixpkgs.nixlore.dev>
In-Reply-To: <548082@nixpkgs.nixlore.dev>
References: <548082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548082/commits/e008a8fd7bdafb069c1a0dda800c58e0c9dfc333
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lc/lcalc/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/lc/lcalc/package.nix b/pkgs/by-name/lc/lcalc/package.nix
index e29277b96f37..64f591d9f107 100644
--- a/pkgs/by-name/lc/lcalc/package.nix
+++ b/pkgs/by-name/lc/lcalc/package.nix
@@ -19,6 +19,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-L9502+lwSPLk63C14Pxa8OZWhnY4OqKv9WudZO2vP7E=";
   };
 
+  # upstream ships a patched ltmain.sh from libtool 2.5.4. the patch
+  # is already included in libtool 2.6.1.
+  postPatch = "sed -i '/ltmain.sh/d' configure.ac";
+
   nativeBuildInputs = [
     autoreconfHook
     gengetopt
