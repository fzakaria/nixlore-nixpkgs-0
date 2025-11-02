From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gradle_7: mark as insecure
Date: Sun, 02 Nov 2025 10:28:43 +0000
Message-ID: <457764.patch.af29f0e92c06@nixpkgs.nixlore.dev>
In-Reply-To: <457764@nixpkgs.nixlore.dev>
References: <457764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457764/commits/af29f0e92c0683322952a1653434c8c2783d83bb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not think that #358845 will be finished by the
planned release date for 25.11, so let's mark is as
insecure to make it explicit that Gradle 7 is unsupported.

(cherry picked from commit c689bfd9b2c0ab994d1fa9925e6229359b172451)
---
 pkgs/development/tools/build-managers/gradle/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
index 479f6afa75a4..685a5290cdc5 100644
--- a/pkgs/development/tools/build-managers/gradle/default.nix
+++ b/pkgs/development/tools/build-managers/gradle/default.nix
@@ -233,6 +233,9 @@ rec {
     version = "7.6.6";
     hash = "sha256-Zz2XdvMDvHBI/DMp0jLW6/EFGweJO9nRFhb62ahnO+A=";
     defaultJava = jdk17;
+    meta.knownVulnerabilities = [
+      "Gradle 7 no longer receives security updates with the release of Gradle 9 on 31 July 2025. https://endoflife.date/gradle"
+    ];
   };
 
   wrapGradle =
