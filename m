From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/17] jenkins: Enable strictDeps and __structuredAttrs
Date: Sun, 02 Aug 2026 03:07:00 +0000
Message-ID: <548300.patch.66b1c22b1ddf@nixpkgs.nixlore.dev>
In-Reply-To: <548300@nixpkgs.nixlore.dev>
References: <548300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548300/commits/66b1c22b1ddfbce09b4960e96d1fc9e4e67419a3
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/je/jenkins/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/je/jenkins/package.nix b/pkgs/by-name/je/jenkins/package.nix
index 46338c62722f..63a64f804151 100644
--- a/pkgs/by-name/je/jenkins/package.nix
+++ b/pkgs/by-name/je/jenkins/package.nix
@@ -20,6 +20,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "jenkins";
   version = "2.568.1";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchurl {
     url = "https://get.jenkins.io/war-stable/${finalAttrs.version}/jenkins.war";
     hash = "sha256-WPJPOWX773cIYp++FY1RvxOP/Vd8rbyGtGNn6K0L64M=";
