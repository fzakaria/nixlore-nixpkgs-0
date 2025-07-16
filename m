From: "Michael Hoang" <enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] make-system-tarball: drop references to build closure
Date: Wed, 16 Jul 2025 06:41:26 +0000
Message-ID: <425700.patch.575a9f0e0bcb@nixpkgs.nixlore.dev>
In-Reply-To: <425700@nixpkgs.nixlore.dev>
References: <425700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425700/commits/575a9f0e0bcb38805683668d642a9d3b313be695
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/make-system-tarball.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/lib/make-system-tarball.nix b/nixos/lib/make-system-tarball.nix
index f84fe8f5cbac..9f1e3bd1e874 100644
--- a/nixos/lib/make-system-tarball.nix
+++ b/nixos/lib/make-system-tarball.nix
@@ -41,6 +41,10 @@ stdenv.mkDerivation {
   name = "tarball";
   __structuredAttrs = true;
 
+  # the tarball will be self-contained so we can drop references
+  # to the closure that was used to build it
+  unsafeDiscardReferences.out = true;
+
   buildCommandPath = ./make-system-tarball.sh;
   nativeBuildInputs = extraInputs;
 
