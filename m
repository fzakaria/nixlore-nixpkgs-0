From: "Jamie Rolfs" <jamie.rolfs@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atuin: enable `ai` and `hex` build features
Date: Mon, 30 Mar 2026 20:13:26 +0000
Message-ID: <505093.patch.75b2cbd0ddf5@nixpkgs.nixlore.dev>
In-Reply-To: <505093@nixpkgs.nixlore.dev>
References: <505093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505093/commits/75b2cbd0ddf55bbd76fc673a8e61a739343b02a5
X-GitHub-Login: jrolfs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These features were added to atuin's defaults upstream but were missed
when the nixpkgs package was last updated. Since `buildNoDefaultFeatures`
is set and features are listed explicitly (to exclude `check-update`),
new default features need to be added here manually.

Co-Authored-By: Claude Opus 4.6 <noreply@anthropic.com>
---
 pkgs/by-name/at/atuin/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/at/atuin/package.nix b/pkgs/by-name/at/atuin/package.nix
index a4c9eb14f64b..83621305b800 100644
--- a/pkgs/by-name/at/atuin/package.nix
+++ b/pkgs/by-name/at/atuin/package.nix
@@ -29,6 +29,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "sync"
     "clipboard"
     "daemon"
+    "ai"
+    "hex"
   ];
 
   nativeBuildInputs = [ installShellFiles ];
