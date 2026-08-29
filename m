From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] orc: re-enable buildDevDoc
Date: Sat, 29 Aug 2026 13:09:09 +0000
Message-ID: <557688.patch.f95cc368a1d2@nixpkgs.nixlore.dev>
In-Reply-To: <557688@nixpkgs.nixlore.dev>
References: <557688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557688/commits/f95cc368a1d2c05a2d0a9c76910f3ae638546012
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/orc/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/or/orc/package.nix b/pkgs/by-name/or/orc/package.nix
index 56099e52dcba..5468b74b990a 100644
--- a/pkgs/by-name/or/orc/package.nix
+++ b/pkgs/by-name/or/orc/package.nix
@@ -6,10 +6,8 @@
   fetchFromGitLab,
   meson,
   ninja,
-  # FIXME: hotdoc errors out due to issues discovering libclang paths
-  # See https://github.com/NixOS/nixpkgs/issues/514723
   hotdoc,
-  buildDevDoc ? false,
+  buildDevDoc ? true,
 
   # for passthru.tests
   gnuradio,
@@ -28,6 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optional buildDevDoc "devdoc";
   outputBin = "dev"; # compilation tools
+  outputDoc = lib.optionalString buildDevDoc "devdoc";
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
