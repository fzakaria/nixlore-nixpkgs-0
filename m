From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vikunja: enable structuredAttrs
Date: Wed, 04 Nov 2026 15:49:13 +0000
Message-ID: <583212.patch.e74c7d803a71@nixpkgs.nixlore.dev>
In-Reply-To: <583212@nixpkgs.nixlore.dev>
References: <583212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583212/commits/e74c7d803a719a3d3e485ea8036b89d6b772b47a
X-GitHub-Login: rntpts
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
