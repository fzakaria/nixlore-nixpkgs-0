From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] [BAD] gettext: allow vendored csharpexec-test.exe
Date: Wed, 02 Dec 2026 11:33:42 +0000
Message-ID: <596565.patch.1df982f2033a@nixpkgs.nixlore.dev>
In-Reply-To: <596565@nixpkgs.nixlore.dev>
References: <596565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596565/commits/1df982f2033abbf639e9d615b08cc7f42604bf8a
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261202113342.WgRntXZQJiG4Nb1mzbmG2FgcrVHYcqSaHHtgV-HradE@z>

---
 pkgs/development/libraries/gettext/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/gettext/default.nix b/pkgs/development/libraries/gettext/default.nix
index aa242f4e262a..0972a6a258bf 100644
--- a/pkgs/development/libraries/gettext/default.nix
+++ b/pkgs/development/libraries/gettext/default.nix
@@ -49,6 +49,8 @@ stdenv.mkDerivation (finalAttrs: {
     "CFLAGS=-D_FORTIFY_SOURCE=0"
   ];
 
+  allowBinaryBlobPaths = [ "gettext-tools/m4/csharpexec-test.exe" ];
+
   postPatch = ''
     # Older versions of gettext come with a copy of `extern-inline.m4` that is not compatible with clang 18.
     # When a project uses gettext + autoreconfPhase, autoreconfPhase will invoke `autopoint -f`, which will
