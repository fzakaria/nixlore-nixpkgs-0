From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] filezilla, libfilezilla: enable __structuredAttrs
Date: Thu, 29 Oct 2026 10:16:32 +0000
Message-ID: <580451.patch.9384e0890df9@nixpkgs.nixlore.dev>
In-Reply-To: <580451@nixpkgs.nixlore.dev>
References: <580451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580451/commits/9384e0890df9dd3e58d88b03a2175aacc8ce6544
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also enable strictDeps for libfilezilla; filezilla already has it.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/fi/filezilla/package.nix    | 1 +
 pkgs/by-name/li/libfilezilla/package.nix | 3 +++
 2 files changed, 4 insertions(+)

diff --git a/pkgs/by-name/fi/filezilla/package.nix b/pkgs/by-name/fi/filezilla/package.nix
index 918346322c18..0bea5b04c71d 100644
--- a/pkgs/by-name/fi/filezilla/package.nix
+++ b/pkgs/by-name/fi/filezilla/package.nix
@@ -25,6 +25,7 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "filezilla";
   version = "3.71.1";
+  __structuredAttrs = true;
 
   src = fetchurl {
     # Upstream download link was made unstable on purpose
diff --git a/pkgs/by-name/li/libfilezilla/package.nix b/pkgs/by-name/li/libfilezilla/package.nix
index bf6e24388f2f..36f22a6a9305 100644
--- a/pkgs/by-name/li/libfilezilla/package.nix
+++ b/pkgs/by-name/li/libfilezilla/package.nix
@@ -14,6 +14,7 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "libfilezilla";
   version = "0.58.0";
+  __structuredAttrs = true;
 
   src = fetchurl {
     # Upstream download link was made unstable on purpose
@@ -37,6 +38,8 @@ stdenv.mkDerivation (finalAttrs: {
     libiconv
   ];
 
+  strictDeps = true;
+
   enableParallelBuilding = true;
 
   meta = {
