From: "fliiiix" <hi@l33t.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/17] slang: use pcre2grep for update version
Date: Mon, 27 Jul 2026 15:02:06 +0000
Message-ID: <546333.patch.4792a8e10892@nixpkgs.nixlore.dev>
In-Reply-To: <546333@nixpkgs.nixlore.dev>
References: <546333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546333/commits/4792a8e108927404bbbf3ee1edd49652b01fa661
X-GitHub-Login: fliiiix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slang/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sl/slang/package.nix b/pkgs/by-name/sl/slang/package.nix
index fe263b6b09ea..5260e5bf36d7 100644
--- a/pkgs/by-name/sl/slang/package.nix
+++ b/pkgs/by-name/sl/slang/package.nix
@@ -67,13 +67,13 @@ stdenv.mkDerivation rec {
   passthru = {
     updateScript = writeScript "update-slang" ''
       #!/usr/bin/env nix-shell
-      #!nix-shell -i bash -p curl pcre common-updater-scripts
+      #!nix-shell -i bash -p curl pcre2 common-updater-scripts
 
       set -eu -o pipefail
 
       # Expect the text in format of 'Version 2.3.3</td>'
       new_version="$(curl -s https://www.jedsoft.org/slang/ |
-          pcregrep -o1 'Version ([0-9.]+)</td>')"
+          pcre2grep -o1 'Version ([0-9.]+)</td>')"
       update-source-version ${pname} "$new_version"
     '';
   };
