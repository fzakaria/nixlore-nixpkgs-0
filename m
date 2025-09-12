From: "Marcus Ramberg" <marcus@means.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 54/55] helmfile: add updateScript
Date: Fri, 12 Sep 2025 07:46:49 +0000
Message-ID: <442290.patch.19b7229ed984@nixpkgs.nixlore.dev>
In-Reply-To: <442290@nixpkgs.nixlore.dev>
References: <442290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442290/commits/19b7229ed9846bdce28630586569afaab83e1492
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/helmfile/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/he/helmfile/package.nix b/pkgs/by-name/he/helmfile/package.nix
index c4cadadab1bf..0cd6300c239e 100644
--- a/pkgs/by-name/he/helmfile/package.nix
+++ b/pkgs/by-name/he/helmfile/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   installShellFiles,
   makeWrapper,
+  nix-update-script,
   pluginsDir ? null,
 }:
 
@@ -45,6 +46,7 @@ buildGo125Module rec {
         --fish <($out/bin/helmfile completion fish) \
         --zsh <($out/bin/helmfile completion zsh)
     '';
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Declarative spec for deploying Helm charts";
