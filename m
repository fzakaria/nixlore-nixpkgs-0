From: "Hans Joachim Kliemeck" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] postgresql: fix purl
Date: Wed, 28 Oct 2026 21:43:50 +0000
Message-ID: <580245.patch.1b666b7f8645@nixpkgs.nixlore.dev>
In-Reply-To: <580245@nixpkgs.nixlore.dev>
References: <580245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580245/commits/1b666b7f864597aecc4572e0922657f9f7ba2766
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/generic.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
index 38e5730f9ba3..9d2215e2be96 100644
--- a/pkgs/servers/sql/postgresql/generic.nix
+++ b/pkgs/servers/sql/postgresql/generic.nix
@@ -150,6 +150,11 @@ stdenv'.mkDerivation (finalAttrs: {
     # rev, not tag, on purpose: allows updating when new versions
     # are "stamped" a few days before release (tag).
     inherit hash rev;
+    # rev might be "refs/tags/REL_x_y" which is not a valid tag
+    meta.identifiers.purlParts = {
+      type = "github";
+      spec = "postgres/postgres@${lib.removePrefix "refs/tags/" rev}";
+    };
   };
 
   __structuredAttrs = true;
