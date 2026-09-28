From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] dtc: unbreak on Darwin
Date: Mon, 28 Sep 2026 12:54:35 +0000
Message-ID: <567863.patch.4f9739eee32b@nixpkgs.nixlore.dev>
In-Reply-To: <567863@nixpkgs.nixlore.dev>
References: <567863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567863/commits/4f9739eee32bec2b61bd2c20bcf70864b202d584
X-GitHub-Login: kalishxern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dt/dtc/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/dt/dtc/package.nix b/pkgs/by-name/dt/dtc/package.nix
index c6b4cf138b00..ac0bfd8a6eb0 100644
--- a/pkgs/by-name/dt/dtc/package.nix
+++ b/pkgs/by-name/dt/dtc/package.nix
@@ -71,10 +71,14 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace pyproject.toml --replace-fail "name = 'libfdt'" "name = 'pylibfdt'"
   '';
 
-  # Required for installation of Python library and is innocuous otherwise.
-  env.DESTDIR = "/";
-  # glibc 2.43 C23 const-preserving strchr/strstr macros
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=discarded-qualifiers";
+  env = {
+    # Required for installation of Python library and is innocuous otherwise.
+    DESTDIR = "/";
+  }
+  // lib.optionalAttrs stdenv.cc.isGNU {
+    # glibc 2.43 C23 const-preserving strchr/strstr macros
+    NIX_CFLAGS_COMPILE = "-Wno-error=discarded-qualifiers";
+  };
 
   mesonAutoFeatures = "auto";
   mesonFlags = [
