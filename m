From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/27] build-support/fetchpatch: remove throwIfNot usage
Date: Tue, 26 May 2026 18:28:53 +0000
Message-ID: <524535.patch.317fbe5e1a29@nixpkgs.nixlore.dev>
In-Reply-To: <524535@nixpkgs.nixlore.dev>
References: <524535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524535/commits/317fbe5e1a29c7ec3d11744d78637c424aa9d3d0
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchpatch/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/fetchpatch/default.nix b/pkgs/build-support/fetchpatch/default.nix
index aae62b688739..b350a0a809fa 100644
--- a/pkgs/build-support/fetchpatch/default.nix
+++ b/pkgs/build-support/fetchpatch/default.nix
@@ -38,10 +38,10 @@ in
 let
   inherit (args') stripLen extraPrefix;
 in
-lib.throwIfNot (excludes == [ ] || includes == [ ])
-  "fetchpatch: cannot use excludes and includes simultaneously"
-  fetchurl
-  (
+if excludes != [ ] && includes != [ ] then
+  throw "fetchpatch: cannot use excludes and includes simultaneously"
+else
+  fetchurl (
     {
       nativeBuildInputs = [ patchutils ] ++ nativeBuildInputs;
       postFetch = ''
