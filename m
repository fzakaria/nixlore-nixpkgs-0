From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] payloadsallthethings: add unstableGitUpdater
Date: Tue, 08 Dec 2026 13:41:01 +0000
Message-ID: <599250.patch.233eaa0db6d0@nixpkgs.nixlore.dev>
In-Reply-To: <599250@nixpkgs.nixlore.dev>
References: <599250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599250/commits/233eaa0db6d09a9e69777ffe572999316897a2b6
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/payloadsallthethings/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/pa/payloadsallthethings/package.nix b/pkgs/by-name/pa/payloadsallthethings/package.nix
index ec3575891007..903a70b55f62 100644
--- a/pkgs/by-name/pa/payloadsallthethings/package.nix
+++ b/pkgs/by-name/pa/payloadsallthethings/package.nix
@@ -4,6 +4,7 @@
   stdenvNoCC,
   python3Packages,
   yq,
+  unstableGitUpdater,
 }:
 let
   inherit (python3Packages) mkdocs mkdocs-material pymdown-extensions;
@@ -53,6 +54,8 @@ stdenvNoCC.mkDerivation {
     runHook postInstall
   '';
 
+  passthru.updateScript = unstableGitUpdater { };
+
   meta = {
     homepage = "https://github.com/swisskyrepo/PayloadsAllTheThings";
     description = "List of useful payloads and bypass for Web Application Security and Pentest/CTF";
