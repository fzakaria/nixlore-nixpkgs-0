From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] stdenv/check-meta: exit early if no meta defined
Date: Tue, 28 Apr 2026 18:10:58 +0000
Message-ID: <514492.patch.4084a18fb16e@nixpkgs.nixlore.dev>
In-Reply-To: <514492@nixpkgs.nixlore.dev>
References: <514492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514492/commits/4084a18fb16e211666544fd223dcbba48b17f4d7
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/check-meta.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 31bda9690f69..e3990a8eb0ab 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -403,9 +403,12 @@ let
   # Along with a boolean flag for each reason
   checkValidity =
     attrs:
+    if !attrs ? meta then
+      null
+    else
     # Check meta attribute types first, to make sure it is always called even when there are other issues
     # Note that this is not a full type check and functions below still need to by careful about their inputs!
-    if checkMeta && metaInvalid (attrs.meta or { }) then
+    if checkMeta && metaInvalid attrs.meta then
       {
         reason = "unknown-meta";
         msg = "has an invalid meta attrset:${
