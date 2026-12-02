From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fontconfig: add gettext to build inputs on Darwin
Date: Wed, 02 Dec 2026 04:01:52 +0000
Message-ID: <596410.patch.7bb420cd9a2b@nixpkgs.nixlore.dev>
In-Reply-To: <596410@nixpkgs.nixlore.dev>
References: <596410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596410/commits/7bb420cd9a2baea7ec4efbef89ed823545d91433
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/fontconfig/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/fontconfig/default.nix b/pkgs/development/libraries/fontconfig/default.nix
index fe8db6f8f7f2..5cb65b51ff11 100644
--- a/pkgs/development/libraries/fontconfig/default.nix
+++ b/pkgs/development/libraries/fontconfig/default.nix
@@ -7,6 +7,7 @@
   freetype,
   expat,
   libxslt,
+  gettext,
   gperf,
   dejavu_fonts,
   autoreconfHook,
@@ -41,6 +42,8 @@ stdenv.mkDerivation (finalAttrs: {
     python3
   ];
 
+  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ gettext ];
+
   propagatedBuildInputs = [
     freetype
     expat
