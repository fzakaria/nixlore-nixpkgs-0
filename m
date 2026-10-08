From: "hectorgray" <194114763+hectorgray@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] positron-bin: use upstream CLI launcher
Date: Thu, 08 Oct 2026 07:03:08 +0000
Message-ID: <571625.patch.5ae191f4094f@nixpkgs.nixlore.dev>
In-Reply-To: <571625@nixpkgs.nixlore.dev>
References: <571625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571625/commits/5ae191f4094fab65c562d02422679aa868d40949
X-GitHub-Login: hectorgray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/positron-bin/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/positron-bin/package.nix b/pkgs/by-name/po/positron-bin/package.nix
index 840fff99a260..42bfa65b3228 100644
--- a/pkgs/by-name/po/positron-bin/package.nix
+++ b/pkgs/by-name/po/positron-bin/package.nix
@@ -135,11 +135,11 @@ stdenv.mkDerivation {
         # Fix libGL.so not found errors.
         wrapProgram "$out/share/positron/positron" \
           --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libglvnd ]}" \
-          --add-flags "--disable-updates"
+          --append-flags "--disable-updates"
 
 
         mkdir -p "$out/bin"
-        ln -s "$out/share/positron/positron" "$out/bin/positron"
+        ln -s "$out/share/positron/bin/positron" "$out/bin/positron"
         runHook postInstall
       '';
 
@@ -152,6 +152,7 @@ stdenv.mkDerivation {
     maintainers = with lib.maintainers; [
       b-rodrigues
       detroyejr
+      hectorgray
     ];
     mainProgram = "positron";
     platforms = [
