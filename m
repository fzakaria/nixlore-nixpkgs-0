From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _2bwm: fix build with GCC 15
Date: Sun, 08 Mar 2026 00:41:01 +0000
Message-ID: <497753.patch.1b95cb72a211@nixpkgs.nixlore.dev>
In-Reply-To: <497753@nixpkgs.nixlore.dev>
References: <497753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497753/commits/1b95cb72a2117089142a800e25cfd58a2b9650af
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pass -std=gnu17 to work around incompatible-pointer-types errors.
The upstream code declares callback functions with empty parameter
lists, which GCC 15 (defaulting to gnu23) now rejects.

Ref: #475479
---
 pkgs/applications/window-managers/2bwm/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/window-managers/2bwm/default.nix b/pkgs/applications/window-managers/2bwm/default.nix
index 3b2053fdca26..cedbe5710a8c 100644
--- a/pkgs/applications/window-managers/2bwm/default.nix
+++ b/pkgs/applications/window-managers/2bwm/default.nix
@@ -25,6 +25,8 @@ stdenv.mkDerivation rec {
   # Allow users set their own list of patches
   inherit patches;
 
+  env.NIX_CFLAGS_COMPILE = "-std=gnu17";
+
   buildInputs = [
     libxcb
     libxcb-keysyms
