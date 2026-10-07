From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] q2repro: move env variable into env
Date: Wed, 07 Oct 2026 14:52:35 +0000
Message-ID: <571351.patch.eca0bcf6be8a@nixpkgs.nixlore.dev>
In-Reply-To: <571351@nixpkgs.nixlore.dev>
References: <571351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571351/commits/eca0bcf6be8ac34eac10125796a59d41bed42fa7
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not strictly necessary since stdenv explicitly exports SOURCE_DATE_EPOCH
regardless, but as an environment variable this morally belongs in env anyway.
---
 pkgs/by-name/q2/q2repro/package.nix | 2 +-
 pkgs/by-name/q2/q2repro/update.sh   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/q2/q2repro/package.nix b/pkgs/by-name/q2/q2repro/package.nix
index e4bb0ef08079..10e5b6d2b67e 100644
--- a/pkgs/by-name/q2/q2repro/package.nix
+++ b/pkgs/by-name/q2/q2repro/package.nix
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   # build date and rev number is displayed in the game's console
   revCount = "4613"; # git rev-list --count ${src.rev}
-  SOURCE_DATE_EPOCH = "1790475158"; # git show -s --format=%ct ${src.rev}
+  env.SOURCE_DATE_EPOCH = "1790475158"; # git show -s --format=%ct ${src.rev}
 
   nativeBuildInputs = [
     meson
diff --git a/pkgs/by-name/q2/q2repro/update.sh b/pkgs/by-name/q2/q2repro/update.sh
index 654be0644d67..07b414a85e1e 100755
--- a/pkgs/by-name/q2/q2repro/update.sh
+++ b/pkgs/by-name/q2/q2repro/update.sh
@@ -20,4 +20,4 @@ echo "Updating q2repro to version $version (rev: $rev, date: $sourceDateEpoch)"
 
 update-source-version "$attr" "$version" --rev="${rev}"
 update-source-version "$attr" "$revCount" --ignore-same-hash --version-key=revCount
-update-source-version "$attr" "$sourceDateEpoch" --ignore-same-hash --version-key=SOURCE_DATE_EPOCH
+update-source-version "$attr" "$sourceDateEpoch" --ignore-same-hash --version-key=env.SOURCE_DATE_EPOCH
