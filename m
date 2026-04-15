From: "John Garcia" <jgarcia3788@yahoo.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] decent-sampler: add update.sh
Date: Wed, 15 Apr 2026 20:16:59 +0000
Message-ID: <510404.patch.92ecd1bb2a7f@nixpkgs.nixlore.dev>
In-Reply-To: <510404@nixpkgs.nixlore.dev>
References: <510404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510404/commits/92ecd1bb2a7f30cbc66aba6a170f9d8de0cf78ea
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/decent-sampler/package.nix | 2 ++
 pkgs/by-name/de/decent-sampler/update.sh   | 6 ++++++
 2 files changed, 8 insertions(+)
 create mode 100755 pkgs/by-name/de/decent-sampler/update.sh

diff --git a/pkgs/by-name/de/decent-sampler/package.nix b/pkgs/by-name/de/decent-sampler/package.nix
index 8eeb4e8e2a7f..f6b233277f9b 100644
--- a/pkgs/by-name/de/decent-sampler/package.nix
+++ b/pkgs/by-name/de/decent-sampler/package.nix
@@ -87,6 +87,8 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
+  passthru.updateScript = ./update.sh;
+
   meta = {
     description = "Audio sample player";
     longDescription = ''
diff --git a/pkgs/by-name/de/decent-sampler/update.sh b/pkgs/by-name/de/decent-sampler/update.sh
new file mode 100755
index 000000000000..e167ba344834
--- /dev/null
+++ b/pkgs/by-name/de/decent-sampler/update.sh
@@ -0,0 +1,6 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl xmlstarlet common-updater-scripts
+set -euo pipefail
+page="https://store.decentsamples.com/downloads/decent-sampler/versions/xml"
+latest_version="$(curl -fsSL "$page" | xmlstarlet sel -t -v '(//release)[1]/@version')"
+update-source-version decent-sampler "$latest_version" --ignore-same-version --print-changes
