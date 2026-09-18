From: "Olli Helenius" <liff@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mattermost-desktop: mark broken on Darwin
Date: Fri, 18 Sep 2026 09:46:38 +0000
Message-ID: <564531.patch.396f27a4343d@nixpkgs.nixlore.dev>
In-Reply-To: <564531@nixpkgs.nixlore.dev>
References: <564531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564531/commits/396f27a4343da9dc71e1b9607a39852168519b49
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3df71f14d93a1cab60f0298bbe3fe9bc8b5a495c)
---
 pkgs/by-name/ma/mattermost-desktop/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ma/mattermost-desktop/package.nix b/pkgs/by-name/ma/mattermost-desktop/package.nix
index 27925dfaa77c..054c708a449e 100644
--- a/pkgs/by-name/ma/mattermost-desktop/package.nix
+++ b/pkgs/by-name/ma/mattermost-desktop/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   fetchFromGitHub,
   buildNpmPackage,
   electron_43,
@@ -100,6 +101,8 @@ buildNpmPackage rec {
     changelog = "https://github.com/mattermost/desktop/releases/tag/${src.tag}";
     license = lib.licenses.asl20;
     platforms = electron.meta.platforms;
+    # https://github.com/NixOS/nixpkgs/issues/430763
+    broken = stdenv.hostPlatform.isDarwin;
     maintainers = with lib.maintainers; [
       joko
       liff
