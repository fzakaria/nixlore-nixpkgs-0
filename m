From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vikunja: Set version metadata at build time
Date: Wed, 15 Jul 2026 01:19:17 +0000
Message-ID: <542024.patch.dc1b74336895@nixpkgs.nixlore.dev>
In-Reply-To: <542024@nixpkgs.nixlore.dev>
References: <542024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542024/commits/dc1b74336895c362b47eacbdea8813f6e6fa9983
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise About modal shows the frontend version as "dev".

Assisted-by: Codex gpt-5.6-sol high
(cherry picked from commit 962708f17c4aef6598e0651c534d3e9d05849461)
---
 pkgs/by-name/vi/vikunja/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/vi/vikunja/package.nix b/pkgs/by-name/vi/vikunja/package.nix
index 0f1bbf22d5f6..5d0aa4dcef05 100644
--- a/pkgs/by-name/vi/vikunja/package.nix
+++ b/pkgs/by-name/vi/vikunja/package.nix
@@ -47,6 +47,11 @@ let
       pnpm_10
     ];
 
+    postPatch = ''
+      substituteInPlace src/version.json \
+        --replace-fail '"dev"' '"${finalAttrs.version}"'
+    '';
+
     doCheck = true;
 
     postBuild = ''
