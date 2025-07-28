From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] config: Add microsoftVisualStudioLicenseAccepted option for MSVC
Date: Mon, 28 Jul 2025 06:37:41 +0000
Message-ID: <429005.patch.aa4a38054877@nixpkgs.nixlore.dev>
In-Reply-To: <429005@nixpkgs.nixlore.dev>
References: <429005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429005/commits/aa4a380548776c6417637c874d98bd7899b58c24
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/config.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
index a1a50ec17840..c3c78e9d3e80 100644
--- a/pkgs/top-level/config.nix
+++ b/pkgs/top-level/config.nix
@@ -274,6 +274,18 @@ let
         }
       '';
     };
+
+    microsoftVisualStudioLicenseAccepted = mkOption {
+      type = types.bool;
+      default = false;
+      # getEnv part is in check-meta.nix
+      defaultText = literalExpression ''false || builtins.getEnv "NIXPKGS_ALLOW_UNFREE" == "1"'';
+      description = ''
+        If the Microsoft Visual Studio license has been accepted.
+
+        Please read https://www.visualstudio.com/license-terms/mt644918/ and enable this config if you accept.
+      '';
+    };
   };
 
 in
