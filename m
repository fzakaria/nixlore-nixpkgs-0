From: =?utf-8?q?Andr=C3=A9_Lima?= <me@limwa.pt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/system/activation: write all extra dependencies with structuredAttrs
Date: Mon, 18 May 2026 19:24:49 +0000
Message-ID: <521677.patch.a8ec955f87a0@nixpkgs.nixlore.dev>
In-Reply-To: <521677@nixpkgs.nixlore.dev>
References: <521677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521677/commits/a8ec955f87a0d6db1456bac9a4cd3e8029f035bf
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex GPT 5.4 <noreply@openai.com>
---
 nixos/modules/system/activation/top-level.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
index 5273b55b7308..e7f569fd78e5 100644
--- a/nixos/modules/system/activation/top-level.nix
+++ b/nixos/modules/system/activation/top-level.nix
@@ -42,7 +42,7 @@ let
 
     ${config.system.systemBuilderCommands}
 
-    printf "%s" "$extraDependencies" > "$out/extra-dependencies"
+    printf "%s " "''${extraDependencies[@]}" > "$out/extra-dependencies"
 
     ${optionalString (!config.boot.isContainer && config.boot.bootspec.enable) ''
       ${config.boot.bootspec.writer}
