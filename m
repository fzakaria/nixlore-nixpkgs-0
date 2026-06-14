From: "Shogo Takata" <shogo-takata@st.go.tuat.ac.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] jp-zip-codes: remove
Date: Sun, 14 Jun 2026 15:17:35 +0000
Message-ID: <531687.patch.f08fa14dbc95@nixpkgs.nixlore.dev>
In-Reply-To: <531687@nixpkgs.nixlore.dev>
References: <531687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531687/commits/f08fa14dbc951160f030d7db303ada0c86e8e14d
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mozc now fetches the Japan Post data through its Bazel module
dependencies, so the standalone package is no longer used.

Assisted-by: pi (OpenAI GPT-5.6-sol)
---
 pkgs/by-name/jp/jp-zip-codes/package.nix | 46 ------------------------
 pkgs/top-level/aliases.nix               |  1 +
 2 files changed, 1 insertion(+), 46 deletions(-)
 delete mode 100644 pkgs/by-name/jp/jp-zip-codes/package.nix

diff --git a/pkgs/by-name/jp/jp-zip-codes/package.nix b/pkgs/by-name/jp/jp-zip-codes/package.nix
deleted file mode 100644
index 9d5cce37e034..000000000000
--- a/pkgs/by-name/jp/jp-zip-codes/package.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  stdenvNoCC,
-  nix-update-script,
-}:
-
-stdenvNoCC.mkDerivation {
-  pname = "jp-zip-code";
-  version = "0-unstable-2026-05-01";
-
-  # This package uses a mirror as the source because the
-  # original provider uses the same URL for updated content.
-  src = fetchFromGitHub {
-    owner = "musjj";
-    repo = "jp-zip-codes";
-    rev = "fd586719e8b6c55763e015963eb2b7cb7383ffec";
-    hash = "sha256-88Vr1YySNT1Z+1rqxzT6Mccv/v6wL+HtW10Fmt3SXoA=";
-  };
-
-  installPhase = ''
-    runHook preInstall
-    install -Dt $out ken_all.zip
-    install -Dt $out jigyosyo.zip
-    runHook postInstall
-  '';
-
-  passthru.updateScript = nix-update-script {
-    extraArgs = [
-      "--version"
-      "branch"
-    ];
-  };
-
-  meta = {
-    description = "Zip files containing japanese zip codes";
-    longDescription = "Zip files with japanese zip codes for japanese IME dictionaries";
-    homepage = "https://github.com/musjj/jp-zip-codes";
-    license = lib.licenses.publicDomain;
-    maintainers = with lib.maintainers; [ pineapplehunter ];
-    platforms = lib.platforms.all;
-    # this does not need to be separately built
-    # it only provides some zip files
-    hydraPlatforms = [ ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 0cdd686331da..8c514c013fbc 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1293,6 +1293,7 @@ mapAliases {
   jitsi = throw "'jitsi' has been removed as it relies on gtk2 libraries"; # Added 2026-07-24
   jmtpfs = throw "'jmtpfs' has been removed, as it is unmaintained"; # Added 2026-06-06
   joplin = joplin-cli; # Added 2025-11-03
+  jp-zip-codes = throw "'jp-zip-codes' has been removed as there are no more packages that depend on it"; # Added 2026-06-14
   jpegrescan = throw "'jpegrescan' has been removed due to being archived upstream. Use mozjpeg instead."; # Added 2026-09-18
   jscoverage = throw "jscoverage has been removed, as it was broken"; # Added 2025-08-25
   jsduck = throw "jsduck has been removed, as it was broken and unmaintained upstream."; # Added 2025-12-02
