From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitrs: fix build with system libgit2
Date: Tue, 10 Nov 2026 00:29:48 +0000
Message-ID: <585805.patch.6b359406acb0@nixpkgs.nixlore.dev>
In-Reply-To: <585805@nixpkgs.nixlore.dev>
References: <585805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585805/commits/6b359406acb099fb69cd23980de391fc9f4b06a4
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitrs/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gi/gitrs/package.nix b/pkgs/by-name/gi/gitrs/package.nix
index 356744ae8b69..529f01485153 100644
--- a/pkgs/by-name/gi/gitrs/package.nix
+++ b/pkgs/by-name/gi/gitrs/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   openssl,
   pkg-config,
+  libgit2,
   libiconv,
   rustPlatform,
   libz,
@@ -27,6 +28,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
+    libgit2
     openssl.dev
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
