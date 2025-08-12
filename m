From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] antora-ui-default: deprecate phases
Date: Tue, 12 Aug 2025 20:39:29 +0000
Message-ID: <433193.patch.7e89dbf27533@nixpkgs.nixlore.dev>
In-Reply-To: <433193@nixpkgs.nixlore.dev>
References: <433193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433193/commits/7e89dbf27533fd45861b88ebde3aab0a56c7eaec
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/antora-ui-default/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/antora-ui-default/package.nix b/pkgs/by-name/an/antora-ui-default/package.nix
index 7da104702a55..081758d8493f 100644
--- a/pkgs/by-name/an/antora-ui-default/package.nix
+++ b/pkgs/by-name/an/antora-ui-default/package.nix
@@ -40,13 +40,11 @@ stdenvNoCC.mkDerivation {
   # [3]: https://gitlab.com/trueNAHO/antora-ui-default/-/commit/11f563294248e9b64124b9289d639e349f2e9f5f
   src = fetchFromGitLab srcFetchFromGitLab;
 
-  phases = [ "installPhase" ];
-
   # Install '$src/ui-bundle.zip' to '$out/ui-bundle.zip' instead of '$out' to
   # prevent the ZIP from being misidentified as a binary [1].
   #
   # [1]: https://github.com/NixOS/nixpkgs/blob/8885a1e21ad43f8031c738a08029cd1d4dcbc2f7/pkgs/stdenv/generic/setup.sh#L792-L795
-  installPhase = ''
+  buildCommand = ''
     mkdir --parents "$out"
     cp "$src/ui-bundle.zip" "$out"
   '';
