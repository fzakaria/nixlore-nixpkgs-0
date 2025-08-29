From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] slack: copy entire .app on darwin
Date: Fri, 29 Aug 2025 12:34:04 +0000
Message-ID: <438246.patch.a78e39d56666@nixpkgs.nixlore.dev>
In-Reply-To: <438246@nixpkgs.nixlore.dev>
References: <438246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438246/commits/a78e39d566663dcf12ec07ee4eaf38f803b7171d
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
