From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] aws-c-event-stream: enable strictDeps, enable structuredAttrs
Date: Tue, 24 Nov 2026 15:07:51 +0000
Message-ID: <592614.patch.60a205414851@nixpkgs.nixlore.dev>
In-Reply-To: <592614@nixpkgs.nixlore.dev>
References: <592614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592614/commits/60a205414851e741bceb737a33749e01d7bbb38f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/aws-c-event-stream/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/aw/aws-c-event-stream/package.nix b/pkgs/by-name/aw/aws-c-event-stream/package.nix
index 5d3cba750e9f..e4c7284bf9a0 100644
--- a/pkgs/by-name/aw/aws-c-event-stream/package.nix
+++ b/pkgs/by-name/aw/aws-c-event-stream/package.nix
@@ -35,6 +35,8 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optional stdenv.hostPlatform.isMusl libexecinfo;
 
+  strictDeps = true;
+
   cmakeFlags = [
     "-DBUILD_SHARED_LIBS:BOOL=ON"
   ];
@@ -43,6 +45,8 @@ stdenv.mkDerivation (finalAttrs: {
     inherit nix;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "C99 implementation of the vnd.amazon.eventstream content-type";
     homepage = "https://github.com/awslabs/aws-c-event-stream";
