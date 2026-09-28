From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] libphonenumber: modernize
Date: Mon, 28 Sep 2026 14:36:29 +0000
Message-ID: <567892.patch.f337f6a2be10@nixpkgs.nixlore.dev>
In-Reply-To: <567892@nixpkgs.nixlore.dev>
References: <567892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567892/commits/f337f6a2be10bcdf9433bf127786da92a8bf6af2
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libphonenumber/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libphonenumber/package.nix b/pkgs/by-name/li/libphonenumber/package.nix
index a754ac7f0b01..76bacb09d909 100644
--- a/pkgs/by-name/li/libphonenumber/package.nix
+++ b/pkgs/by-name/li/libphonenumber/package.nix
@@ -17,6 +17,10 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "libphonenumber";
   version = "9.0.40";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+  separateDebugInfo = true;
+
   src = fetchFromGitHub {
     owner = "google";
     repo = "libphonenumber";
@@ -81,8 +85,6 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "PROTOC_BIN" (lib.getExe buildPackages.protobuf))
   ];
 
-  strictDeps = true;
-
   meta = {
     changelog = "https://github.com/google/libphonenumber/blob/${finalAttrs.src.tag}/release_notes.txt";
     description = "Google's i18n library for parsing and using phone numbers";
