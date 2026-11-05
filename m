From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] vikunja: enable structuredAttrs
Date: Thu, 05 Nov 2026 08:12:49 +0000
Message-ID: <583510.patch.e74c7d803a71@nixpkgs.nixlore.dev>
In-Reply-To: <583510@nixpkgs.nixlore.dev>
References: <583510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583510/commits/e74c7d803a719a3d3e485ea8036b89d6b772b47a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vikunja/frontend.nix | 2 ++
 pkgs/by-name/vi/vikunja/package.nix  | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/pkgs/by-name/vi/vikunja/frontend.nix b/pkgs/by-name/vi/vikunja/frontend.nix
index af3aef3ae2c6..434a4add7aa7 100644
--- a/pkgs/by-name/vi/vikunja/frontend.nix
+++ b/pkgs/by-name/vi/vikunja/frontend.nix
@@ -15,6 +15,8 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "vikunja-frontend";
   inherit version src;
 
+  __structuredAttrs = true;
+
   sourceRoot = "${finalAttrs.src.name}/frontend";
 
   pnpmDeps = fetchPnpmDeps {
diff --git a/pkgs/by-name/vi/vikunja/package.nix b/pkgs/by-name/vi/vikunja/package.nix
index bb881c5ea955..ee879cbd45f2 100644
--- a/pkgs/by-name/vi/vikunja/package.nix
+++ b/pkgs/by-name/vi/vikunja/package.nix
@@ -29,6 +29,8 @@ buildGoModule (finalAttrs: {
   pname = "vikunja";
   version = "2.7.1";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "go-vikunja";
     repo = "vikunja";
