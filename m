From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libipuz: Enable structured attributes and strict dependencies
Date: Sat, 24 Oct 2026 19:08:09 +0000
Message-ID: <578437.patch.4e371d661c1d@nixpkgs.nixlore.dev>
In-Reply-To: <578437@nixpkgs.nixlore.dev>
References: <578437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578437/commits/4e371d661c1d06d5e830170ff086cb6f00e92b7b
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libipuz/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/li/libipuz/package.nix b/pkgs/by-name/li/libipuz/package.nix
index bb1991373f5f..a7bb22e51311 100644
--- a/pkgs/by-name/li/libipuz/package.nix
+++ b/pkgs/by-name/li/libipuz/package.nix
@@ -16,6 +16,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "libipuz";
   version = "0.5.5";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
     owner = "jrb";
@@ -46,6 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    gi-docgen
     json-glib
   ];
 
