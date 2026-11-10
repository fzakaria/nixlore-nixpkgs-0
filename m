From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-ps-rs: fix build with system libgit2
Date: Tue, 10 Nov 2026 20:13:29 +0000
Message-ID: <586358.patch.a9c4d010bfb0@nixpkgs.nixlore.dev>
In-Reply-To: <586358@nixpkgs.nixlore.dev>
References: <586358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586358/commits/a9c4d010bfb00260e0568f0e1a161aaa3f2f3fee
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-ps-rs/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gi/git-ps-rs/package.nix b/pkgs/by-name/gi/git-ps-rs/package.nix
index eaa9b6e947cb..e7ae1fd0a620 100644
--- a/pkgs/by-name/gi/git-ps-rs/package.nix
+++ b/pkgs/by-name/gi/git-ps-rs/package.nix
@@ -4,6 +4,7 @@
   rustPlatform,
   pkg-config,
   dbus,
+  libgit2,
   openssl,
 }:
 
@@ -24,6 +25,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [
+    libgit2
     openssl
     dbus
   ];
