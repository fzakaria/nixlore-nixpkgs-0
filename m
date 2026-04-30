From: "Rine Amakawa" <Misaka13514@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] freerouting: disable telemetry
Date: Thu, 30 Apr 2026 06:10:11 +0000
Message-ID: <514956.patch.a082ced3f150@nixpkgs.nixlore.dev>
In-Reply-To: <514956@nixpkgs.nixlore.dev>
References: <514956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514956/commits/a082ced3f15015908e1b117079c316e5df0508a1
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freerouting/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/fr/freerouting/package.nix b/pkgs/by-name/fr/freerouting/package.nix
index c5f8a959b7c9..328e212d4570 100644
--- a/pkgs/by-name/fr/freerouting/package.nix
+++ b/pkgs/by-name/fr/freerouting/package.nix
@@ -63,6 +63,11 @@ stdenv.mkDerivation (finalAttrs: {
     # The rewrite-gradle plugin breaks the nixDownloadDeps task injected by fetchDeps
     substituteInPlace build.gradle \
       --replace-fail "rewrite 'org.openrewrite.recipe:rewrite-gradle:2.3.0'" ""
+    # Disable telemetry and contact options by default
+    substituteInPlace src/main/java/app/freerouting/settings/UserProfileSettings.java \
+      --replace-fail 'public Boolean isTelemetryAllowed = true;' 'public Boolean isTelemetryAllowed = false;'
+    substituteInPlace src/main/java/app/freerouting/settings/UserProfileSettings.java \
+      --replace-fail 'public Boolean isContactAllowed = true;' 'public Boolean isContactAllowed = false;'
   '';
 
   installPhase = ''
