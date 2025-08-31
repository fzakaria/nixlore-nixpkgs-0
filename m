From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] kent: add updateScript
Date: Sun, 31 Aug 2025 14:58:37 +0000
Message-ID: <438937.patch.ecb4b982dbde@nixpkgs.nixlore.dev>
In-Reply-To: <438937@nixpkgs.nixlore.dev>
References: <438937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438937/commits/ecb4b982dbde16946f2d87e50f4e5e4a40953f2d
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/kent/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ke/kent/package.nix b/pkgs/by-name/ke/kent/package.nix
index c716287b77e4..7a8861dd4c2e 100644
--- a/pkgs/by-name/ke/kent/package.nix
+++ b/pkgs/by-name/ke/kent/package.nix
@@ -12,6 +12,9 @@
   bash,
   fetchFromGitHub,
   which,
+  writeShellScript,
+  jq,
+  nix-update,
 }:
 stdenv.mkDerivation rec {
   pname = "kent";
@@ -85,6 +88,11 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
+  passthru.updateScript = writeShellScript "update-kent" ''
+    latestVersion=$(curl ''${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} --fail --silent https://api.github.com/repos/ucscGenomeBrowser/kent/releases/latest | ${lib.getExe jq} --raw-output .tag_name | grep -oP '(?<=v)\d+')
+    ${lib.getExe nix-update} kent --version $latestVersion
+  '';
+
   meta = {
     description = "UCSC Genome Bioinformatics Group's suite of biological analysis tools, i.e. the kent utilities";
     homepage = "http://genome.ucsc.edu";
