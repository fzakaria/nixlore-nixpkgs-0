From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] fetchMavenArtifact: accept passthru
Date: Thu, 19 Nov 2026 13:07:19 +0000
Message-ID: <590461.patch.33b8347122e2@nixpkgs.nixlore.dev>
In-Reply-To: <590461@nixpkgs.nixlore.dev>
References: <590461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590461/commits/33b8347122e2333ac05783ff64acd106271cac62
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/build-support/fetchmavenartifact/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchmavenartifact/default.nix b/pkgs/build-support/fetchmavenartifact/default.nix
index 58b923d2e1fc..5029f25400b5 100644
--- a/pkgs/build-support/fetchmavenartifact/default.nix
+++ b/pkgs/build-support/fetchmavenartifact/default.nix
@@ -33,6 +33,7 @@ args@{
   urls ? [ ],
   # Metadata
   meta ? { },
+  passthru ? { },
   # The rest of the arguments are just forwarded to `fetchurl`.
   ...
 }:
@@ -74,6 +75,7 @@ let
       "repos"
       "url"
       "meta"
+      "passthru"
     ]
     // {
       urls = urls_;
@@ -96,5 +98,8 @@ stdenv.mkDerivation {
   '';
   # We also add a `jar` attribute that can be used to easily obtain the path
   # to the downloaded jar file.
-  passthru.jar = jar;
+  passthru = {
+    inherit jar;
+  }
+  // passthru;
 }
