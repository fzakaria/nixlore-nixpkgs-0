From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libwebp: enable strictDeps
Date: Fri, 06 Nov 2026 17:31:15 +0000
Message-ID: <584102.patch.82e6907c7e01@nixpkgs.nixlore.dev>
In-Reply-To: <584102@nixpkgs.nixlore.dev>
References: <584102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584102/commits/82e6907c7e01d51a77bf9c7d9e9195a078d91877
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libwebp/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libwebp/package.nix b/pkgs/by-name/li/libwebp/package.nix
index a3f4955b96b1..20a84cc5a43d 100644
--- a/pkgs/by-name/li/libwebp/package.nix
+++ b/pkgs/by-name/li/libwebp/package.nix
@@ -80,6 +80,8 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optionals tiffSupport [ libtiff ]
     ++ lib.optionals gifSupport [ giflib ];
 
+  strictDeps = true;
+
   passthru.tests = {
     inherit
       gd
