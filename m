From: "Leon Schneider" <LeonSchneider29@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teamspeak-server: 3.13.7 -> 3.13.9, and fix the update script
Date: Tue, 08 Dec 2026 21:38:52 +0000
Message-ID: <599580.patch.1e890928be77@nixpkgs.nixlore.dev>
In-Reply-To: <599580@nixpkgs.nixlore.dev>
References: <599580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599580/commits/1e890928be770b2d9ccd126bc2aa474986414b30
X-GitHub-Login: Leoguy77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

3.13.8 fixes CVE-2026-4390 (use-after-free via inconsistent connection
state), CVE-2026-4391 (heap buffer overflow in ECC key parsing) and
CVE-2026-4392 (assertion failure via crafted input), all reachable by
remote attackers. 3.13.9 is the follow-up for a variant of CVE-2026-4391
that the 3.13.8 fix did not cover.

The query ports (10011/10022) are commonly exposed to the internet, so
this is worth backporting.

The update script could not have bumped this package, for three separate
reasons:

* It pointed at pkgs/applications/networking/instant-messengers/teamspeak/server.nix,
  a path that no longer exists since the package moved to pkgs/by-name.
  The file is now located through meta.position, as other packages do.
* The version scrape used `pup "#server .linux .version"`, which returns
  null because the downloads page no longer has an id="server" element
  with version child nodes. It now scrapes the tarball URLs the page
  links, which cannot advertise a version it does not host.
* A failed scrape is now an error instead of an empty version passed to
  update-source-version.

Verified: the new script takes upstream's 3.13.7 to 3.13.9 with both
hashes correct, the result builds, and a second run is a no-op.
---
 pkgs/by-name/te/teamspeak_server/package.nix | 44 +++++++++++++-------
 1 file changed, 30 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/te/teamspeak_server/package.nix b/pkgs/by-name/te/teamspeak_server/package.nix
index 0660372a4161..9b5a50a911a7 100644
--- a/pkgs/by-name/te/teamspeak_server/package.nix
+++ b/pkgs/by-name/te/teamspeak_server/package.nix
@@ -12,15 +12,15 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "teamspeak-server";
-  version = "3.13.7";
+  version = "3.13.9";
 
   src = fetchurl {
     url = "https://files.teamspeak-services.com/releases/server/${version}/teamspeak3-server_linux_${arch}-${version}.tar.bz2";
     sha256 =
       if stdenv.hostPlatform.is64bit then
-        "sha256-d1pXMamAmAHkyPkGbNm8ViobNoVTE5wSSfKgdA1QBB4="
+        "sha256-NQSbCA0jsAHTIHnv8L4UBPLZeE+8dFeIdCLsE0wJXVo="
       else
-        "sha256-aMEDOnvBeKfzG8lDFhU8I5DYgG53IsCDBMV2MUyJi2g=";
+        "sha256-cpjHyUzi7+/3SK9ndN50VVBE3s50I4ZO21QC7WKXoLo=";
   };
 
   buildInputs = [
@@ -45,27 +45,43 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
-  passthru.updateScript = writeScript "update-teampeak-server" ''
+  passthru.updateScript = writeScript "update-teamspeak-server" ''
     #!/usr/bin/env nix-shell
-    #!nix-shell -i bash -p common-updater-scripts curl gnugrep gnused jq pup
+    #!nix-shell -i bash -p common-updater-scripts curl gnugrep gnused
 
     set -eu -o pipefail
 
-    version=$( \
-      curl https://www.teamspeak.com/en/downloads/ \
-        | pup "#server .linux .version json{}" \
-        | jq -r ".[0].text"
-    )
+    # The downloads page no longer has an element with id="server" carrying the
+    # version in child nodes, so scrape the tarball URLs it links instead. Those
+    # are the distribution links themselves, which makes this the more direct
+    # source: the page cannot advertise a version it does not host.
+    version=$(curl -fsSL https://www.teamspeak.com/en/downloads/ \
+      | grep -oE 'releases/server/[0-9]+\.[0-9]+\.[0-9]+/teamspeak3-server_linux_amd64-[0-9.]+\.tar\.bz2' \
+      | head -1 \
+      | sed -E 's|.*/server/([0-9]+(\.[0-9]+)+)/.*|\1|')
+
+    # Fail loudly rather than pass an empty string to update-source-version,
+    # which would otherwise "succeed" while rewriting nothing useful.
+    if [[ ! "$version" =~ ^[0-9]+(\.[0-9]+)+$ ]]; then
+      echo "could not determine the current server version (got '$version')" >&2
+      exit 1
+    fi
+
+    # Ask the derivation where its .nix file is instead of hardcoding a path:
+    # the package lives in pkgs/by-name now, so a hardcoded old location rots.
+    nixFile=$(nix-instantiate --eval --strict -A "teamspeak_server.meta.position" \
+      | sed -re 's^"(.*):[0-9]+"$^\1^')
 
     versionOld=$(nix-instantiate --eval --strict -A "teamspeak_server.version")
 
-    nixFile=pkgs/applications/networking/instant-messengers/teamspeak/server.nix
-
-    update-source-version teamspeak_server "$version" --system=i686-linux
+    # Both architectures live in one src attribute. Bump the 32-bit hash, park
+    # the version back so the second call still sees a version change, then
+    # bump the 64-bit hash.
+    update-source-version teamspeak_server "$version" --system=i686-linux --file="$nixFile"
 
     sed -i -e "s/version = \"$version\";/version = $versionOld;/" "$nixFile"
 
-    update-source-version teamspeak_server "$version" --system=x86_64-linux
+    update-source-version teamspeak_server "$version" --system=x86_64-linux --file="$nixFile"
   '';
 
   meta = {
