From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] slack: copy entire .app on darwin
Date: Tue, 09 Sep 2025 12:18:39 +0000
Message-ID: <441448.patch.d1b3b3cec523@nixpkgs.nixlore.dev>
In-Reply-To: <441448@nixpkgs.nixlore.dev>
References: <441448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441448/commits/d1b3b3cec523a9d360b257b97126877297dfe3d3
X-GitHub-Login: timothyklim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a78e39d566663dcf12ec07ee4eaf38f803b7171d)
---
 pkgs/by-name/sl/slack/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sl/slack/package.nix b/pkgs/by-name/sl/slack/package.nix
index 595a5f809420..443f8ffcf78b 100644
--- a/pkgs/by-name/sl/slack/package.nix
+++ b/pkgs/by-name/sl/slack/package.nix
@@ -228,12 +228,12 @@ let
 
     nativeBuildInputs = [ undmg ];
 
-    sourceRoot = "Slack.app";
+    sourceRoot = ".";
 
     installPhase = ''
       runHook preInstall
-      mkdir -p $out/Applications/Slack.app
-      cp -R . $out/Applications/Slack.app
+      mkdir -p $out/Applications
+      cp -a Slack.app $out/Applications
       runHook postInstall
     '';
   };
