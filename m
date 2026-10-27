From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/43] far2l: install AppStream metainfo
Date: Tue, 27 Oct 2026 09:19:34 +0000
Message-ID: <579597.patch.60fcaf3b1a3a@nixpkgs.nixlore.dev>
In-Reply-To: <579597@nixpkgs.nixlore.dev>
References: <579597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579597/commits/60fcaf3b1a3a1c53a1bedd1a96096c6fc8c34fe3
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/fa/far2l/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/fa/far2l/package.nix b/pkgs/by-name/fa/far2l/package.nix
index 7b9b5c25bd7b..4355b24a34fb 100644
--- a/pkgs/by-name/fa/far2l/package.nix
+++ b/pkgs/by-name/fa/far2l/package.nix
@@ -8,6 +8,7 @@
   ninja,
   pkg-config,
   perl,
+  python3,
   bash,
   xdg-utils,
   zip,
@@ -61,6 +62,8 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     perl
     makeWrapper
+    # generates the AppStream metainfo
+    (python3.pythonOnBuildForHost.withPackages (ps: [ ps.markdown ]))
   ];
 
   buildInputs = [
