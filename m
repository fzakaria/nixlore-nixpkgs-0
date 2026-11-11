From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sequoia-git: fix build with system libgit2
Date: Wed, 11 Nov 2026 18:15:24 +0000
Message-ID: <586835.patch.725be65f4ae9@nixpkgs.nixlore.dev>
In-Reply-To: <586835@nixpkgs.nixlore.dev>
References: <586835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586835/commits/725be65f4ae9ea37fb1861f72872dfdf11fc7120
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/sequoia-git/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/se/sequoia-git/package.nix b/pkgs/by-name/se/sequoia-git/package.nix
index 926be6c54991..b86b4e6b35d2 100644
--- a/pkgs/by-name/se/sequoia-git/package.nix
+++ b/pkgs/by-name/se/sequoia-git/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  libgit2,
   rustPlatform,
   fetchFromGitLab,
   openssl,
@@ -26,6 +27,7 @@ rustPlatform.buildRustPackage (final: {
   cargoHash = "sha256-/9/nTqCRi74TMToWQjtnnzQ8en+nqKT8gUipNcHTxvs=";
 
   buildInputs = [
+    libgit2
     openssl.dev
     nettle.dev
     sqlite.dev
