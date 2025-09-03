From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] procps: use `lib.optionals`
Date: Wed, 03 Sep 2025 12:17:56 +0000
Message-ID: <439832.patch.de62b313252c@nixpkgs.nixlore.dev>
In-Reply-To: <439832@nixpkgs.nixlore.dev>
References: <439832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439832/commits/de62b313252c42baec203efbbec0682b82fcbf9a
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/procps-ng/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/procps-ng/default.nix b/pkgs/os-specific/linux/procps-ng/default.nix
index 124799035976..f162cf0cfd00 100644
--- a/pkgs/os-specific/linux/procps-ng/default.nix
+++ b/pkgs/os-specific/linux/procps-ng/default.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-IocNb+skeK22F85PCaeHrdry0mDFqKp7F9iJqWLF5C4=";
   };
 
-  buildInputs = [ ncurses ] ++ lib.optional withSystemd systemd;
+  buildInputs = [ ncurses ] ++ lib.optionals withSystemd [ systemd ];
   nativeBuildInputs = [
     pkg-config
     autoreconfHook
@@ -46,8 +46,8 @@ stdenv.mkDerivation (finalAttrs: {
     "--disable-modern-top"
     "--enable-watch8bit"
   ]
-  ++ lib.optional withSystemd "--with-systemd"
-  ++ lib.optional stdenv.hostPlatform.isMusl "--disable-w"
+  ++ lib.optionals withSystemd [ "--with-systemd" ]
+  ++ lib.optionals stdenv.hostPlatform.isMusl [ "--disable-w" ]
   ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
     "ac_cv_func_malloc_0_nonnull=yes"
     "ac_cv_func_realloc_0_nonnull=yes"
