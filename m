From: "tioan" <mail@tioan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] froide: fix build of pinned django-oauth-toolkit
Date: Sun, 22 Nov 2026 18:25:17 +0000
Message-ID: <591806.patch.8db94c265ad5@nixpkgs.nixlore.dev>
In-Reply-To: <591806@nixpkgs.nixlore.dev>
References: <591806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591806/commits/8db94c265ad5ba440d2547b6da35f7674c8e176b
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/fr/froide/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/fr/froide/package.nix b/pkgs/by-name/fr/froide/package.nix
index 77c6ec70f8c9..88f668331eda 100644
--- a/pkgs/by-name/fr/froide/package.nix
+++ b/pkgs/by-name/fr/froide/package.nix
@@ -28,6 +28,11 @@ let
         src = old.src.override {
           hash = "sha256-eRQzAFUvSgoDiP7LW/+hMrNxHuXVxY+wc/E3VU/zeXo=";
         };
+
+        # 3.3.0 has no "--dist loadfile" in pyproject.toml to remove
+        preCheck = ''
+          export DJANGO_SETTINGS_MODULE=tests.settings
+        '';
       });
 
       # custom python module part of froide
