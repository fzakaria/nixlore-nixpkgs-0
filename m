From: "Hans Joachim Kliemeck" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libpq: fix purl
Date: Wed, 28 Oct 2026 21:43:51 +0000
Message-ID: <580245.patch.ad4abb1f71d0@nixpkgs.nixlore.dev>
In-Reply-To: <580245@nixpkgs.nixlore.dev>
References: <580245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580245/commits/ad4abb1f71d00c7596024cfbeb5ab4eb7d79f5c5
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/libpq.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/sql/postgresql/libpq.nix b/pkgs/servers/sql/postgresql/libpq.nix
index 96c05fdf54c6..42b4212f31ba 100644
--- a/pkgs/servers/sql/postgresql/libpq.nix
+++ b/pkgs/servers/sql/postgresql/libpq.nix
@@ -42,12 +42,17 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "libpq";
   version = "18.6";
 
-  src = fetchFromGitHub {
+  src = fetchFromGitHub rec {
     owner = "postgres";
     repo = "postgres";
     # rev, not tag, on purpose: see generic.nix.
     rev = "refs/tags/REL_18_6";
     hash = "sha256-ySffxlG7jlNyzx++BmIN+WuaQ9TMAJt/qER9wIjd6B8=";
+    # rev might be "refs/tags/REL_x_y" which is not a valid tag
+    meta.identifiers.purlParts = {
+      type = "github";
+      spec = "postgres/postgres@${lib.removePrefix "refs/tags/" rev}";
+    };
   };
 
   __structuredAttrs = true;
