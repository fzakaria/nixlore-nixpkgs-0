From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocamlPackages.systemd: replace `meta.platform` with `meta.platforms`
Date: Wed, 03 Sep 2025 08:02:50 +0000
Message-ID: <439778.patch.22d1b9750f96@nixpkgs.nixlore.dev>
In-Reply-To: <439778@nixpkgs.nixlore.dev>
References: <439778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439778/commits/22d1b9750f969202adaf9f074e7a9f9f8d0e49c0
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`platform` is not a valid attr in meta an makes check-meta fail

(cherry picked from commit 9494f24765d6f69de6e6bc9a030acebd8195462e)
---
 pkgs/development/ocaml-modules/systemd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/systemd/default.nix b/pkgs/development/ocaml-modules/systemd/default.nix
index f729601d3a74..ce6410a282bd 100644
--- a/pkgs/development/ocaml-modules/systemd/default.nix
+++ b/pkgs/development/ocaml-modules/systemd/default.nix
@@ -16,7 +16,7 @@ buildDunePackage {
   minimalOCamlVersion = "4.06";
   propagatedBuildInputs = [ systemdLibs ];
   meta = {
-    platform = lib.platforms.linux;
+    platforms = lib.platforms.linux;
     description = "OCaml module for native access to the systemd facilities";
     license = lib.licenses.lgpl3Only;
     maintainers = [ lib.maintainers.atagen ];
