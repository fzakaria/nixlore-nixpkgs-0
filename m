From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wechat-uos: add linux known CWE-78 vulnerability
Date: Tue, 10 Feb 2026 08:04:15 +0000
Message-ID: <488998.patch.538e124c9024@nixpkgs.nixlore.dev>
In-Reply-To: <488998@nixpkgs.nixlore.dev>
References: <488998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488998/commits/538e124c90248721f4601ea58b15d78af29c7d19
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/wechat-uos/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/we/wechat-uos/package.nix b/pkgs/by-name/we/wechat-uos/package.nix
index f6c89f75e50e..2438b13e452d 100644
--- a/pkgs/by-name/we/wechat-uos/package.nix
+++ b/pkgs/by-name/we/wechat-uos/package.nix
@@ -194,6 +194,14 @@ let
           xddxdd
         ];
         mainProgram = "wechat-uos";
+        knownVulnerabilities = [
+          ''
+            CWE-78: Clicking on a file attachment whose name contains backtick-quoted
+            commands will cause it to be executed.
+
+            Reference: https://archive.ph/A5McZ (Chinese)
+          ''
+        ];
       };
     };
 in
