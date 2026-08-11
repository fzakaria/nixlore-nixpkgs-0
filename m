From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vapoursynth-editor: inherit pname and version
Date: Tue, 11 Aug 2026 08:13:53 +0000
Message-ID: <551389.patch.1e9cf5c6f567@nixpkgs.nixlore.dev>
In-Reply-To: <551389@nixpkgs.nixlore.dev>
References: <551389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551389/commits/1e9cf5c6f567e113f745195c6f41df0e9933d86a
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vapoursynth/editor.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/va/vapoursynth/editor.nix b/pkgs/by-name/va/vapoursynth/editor.nix
index 3291bb7d625c..52b1a8b13154 100644
--- a/pkgs/by-name/va/vapoursynth/editor.nix
+++ b/pkgs/by-name/va/vapoursynth/editor.nix
@@ -83,6 +83,7 @@ let
     in
     runCommand "${unwrapped.name}-with-plugins"
       {
+        inherit (unwrapped) pname version;
         nativeBuildInputs = [ makeWrapper ];
         passthru = {
           withPlugins = plugins': withPlugins (plugins ++ plugins');
