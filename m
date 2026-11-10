From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oxide-rs: fix build with system aws-lc
Date: Tue, 10 Nov 2026 15:14:01 +0000
Message-ID: <586177.patch.1b83ff4796b3@nixpkgs.nixlore.dev>
In-Reply-To: <586177@nixpkgs.nixlore.dev>
References: <586177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586177/commits/1b83ff4796b3ce913c7db8e231ad82cd05868c48
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ox/oxide-rs/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ox/oxide-rs/package.nix b/pkgs/by-name/ox/oxide-rs/package.nix
index d27ce456b66a..004b79cb791c 100644
--- a/pkgs/by-name/ox/oxide-rs/package.nix
+++ b/pkgs/by-name/ox/oxide-rs/package.nix
@@ -2,6 +2,7 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  aws-lc,
   cacert,
   curl,
   pkg-config,
@@ -57,6 +58,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
+    aws-lc
     curl
     libgit2
     openssl
