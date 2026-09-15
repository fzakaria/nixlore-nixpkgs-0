From: "Yannik Tausch" <yannik.tausch@quantco.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.litellm: 1.98.0 -> 1.100.1, anchor updateScript version regex
Date: Tue, 15 Sep 2026 08:03:57 +0000
Message-ID: <563504.patch.a6544ce97368@nixpkgs.nixlore.dev>
In-Reply-To: <563504@nixpkgs.nixlore.dev>
References: <563504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563504/commits/a6544ce97368961a0990dfe85763def7704b99ac
X-GitHub-Login: ytausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version regex used by updateScript is unanchored:

    "v([0-9]+\\.[0-9]+\\.[0-9]+)"

litellm publishes prerelease tags of the form v1.102.0-rc.1 and
v1.102.0-dev.2 alongside stable ones. re.match accepts the numeric
prefix of those tags, so nix-update extracts "1.102.0" even though no
v1.102.0 tag exists. is_unstable then inspects the already-extracted
number, which no longer contains "rc"/"dev", and the releases.atom feed
does not carry a prerelease flag either, so the bogus version is
accepted as stable. Fetching its source then fails with a 404 and the
automatic update run aborts.

As a result the update script has failed on every run since the regex
was loosened in db6c4dfcb (2026-05-24), leaving the package to be
bumped by hand.

Anchoring the regex keeps prerelease tags out of the candidate set, and
picks up the latest stable release, which the unanchored regex had been
unable to reach.

Assisted-by: OpenAI Codex (DeepSeek 4.1 Flash)
---
 pkgs/development/python-modules/litellm/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/litellm/default.nix b/pkgs/development/python-modules/litellm/default.nix
index d39dbf5b6d8f..1bc556f80e3f 100644
--- a/pkgs/development/python-modules/litellm/default.nix
+++ b/pkgs/development/python-modules/litellm/default.nix
@@ -65,14 +65,14 @@
 
 buildPythonPackage rec {
   pname = "litellm";
-  version = "1.98.0";
+  version = "1.100.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "BerriAI";
     repo = "litellm";
     tag = "v${version}";
-    hash = "sha256-eMquDSSlBo//huXXiys/F36O18VDjv7U1OUe7DrKhus=";
+    hash = "sha256-tJZyZKaicIs+frpOEk3x5x6I4ZC3MTZ3HaCcPoFt/dA=";
   };
 
   nativeBuildInputs = with rustPlatform; [
@@ -89,7 +89,7 @@ buildPythonPackage rec {
       src
       cargoRoot
       ;
-    hash = "sha256-iwgIclG8BGeHDNtm686w2Rxe+9ddvBrz1sMfOBeuKK0=";
+    hash = "sha256-BSYMyX6ZzfDEPB1UxQ2kapgjzvDyK0NZlTl1g3NsH0Q=";
   };
 
   postPatch = ''
@@ -197,7 +197,7 @@ buildPythonPackage rec {
     updateScript = nix-update-script {
       extraArgs = [
         "--version-regex"
-        "v([0-9]+\\.[0-9]+\\.[0-9]+)"
+        "v([0-9]+\\.[0-9]+\\.[0-9]+)$"
       ];
     };
   };
