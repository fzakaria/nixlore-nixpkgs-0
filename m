From: "eihqnh" <eihqnh@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] convco: use sys libgit2 with ExperimentalSha256 enabled
Date: Mon, 09 Nov 2026 08:22:35 +0000
Message-ID: <585314.patch.00ce556c2402@nixpkgs.nixlore.dev>
In-Reply-To: <585314@nixpkgs.nixlore.dev>
References: <585314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585314/commits/00ce556c2402a8cd360c13bf51571ca9028d6047
X-GitHub-Login: eihqnh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/convco/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/co/convco/package.nix b/pkgs/by-name/co/convco/package.nix
index 793da85e7cc4..0169137fca5f 100644
--- a/pkgs/by-name/co/convco/package.nix
+++ b/pkgs/by-name/co/convco/package.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   cmake,
   libiconv,
+  libgit2,
   openssl,
   gitMinimal,
   pkg-config,
@@ -34,6 +35,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [
     openssl
+    (libgit2.override { withExperimentalSha256 = true; })
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     libiconv
