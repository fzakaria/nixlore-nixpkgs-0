From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] internalallthethings: add unstableGitUpdater
Date: Tue, 08 Dec 2026 13:49:39 +0000
Message-ID: <599252.patch.68990f231935@nixpkgs.nixlore.dev>
In-Reply-To: <599252@nixpkgs.nixlore.dev>
References: <599252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599252/commits/68990f2319357a3e7106927db099b2080eb85ad9
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/internalallthethings/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/in/internalallthethings/package.nix b/pkgs/by-name/in/internalallthethings/package.nix
index 8bac7efd957b..4b080b6d5fd6 100644
--- a/pkgs/by-name/in/internalallthethings/package.nix
+++ b/pkgs/by-name/in/internalallthethings/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   stdenvNoCC,
   python3Packages,
+  unstableGitUpdater,
 }:
 let
   inherit (python3Packages) mkdocs mkdocs-material;
@@ -45,6 +46,8 @@ stdenvNoCC.mkDerivation {
     runHook postInstall
   '';
 
+  passthru.updateScript = unstableGitUpdater { };
+
   meta = {
     homepage = "https://github.com/swisskyrepo/InternalAllTheThings";
     description = "Active Directory and Internal Pentest Cheatsheets";
