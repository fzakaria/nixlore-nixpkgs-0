From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] snes9x-gtk: fix build
Date: Wed, 21 Oct 2026 09:15:24 +0000
Message-ID: <576749.patch.d8babe134244@nixpkgs.nixlore.dev>
In-Reply-To: <576749@nixpkgs.nixlore.dev>
References: <576749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576749/commits/d8babe13424489316d509c046a0f5a7c04fc33df
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6.1-Sol)
(cherry picked from commit be918db2df0f93994772cf349ea8c2e4427755ce)
---
 pkgs/by-name/sn/snes9x/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/sn/snes9x/package.nix b/pkgs/by-name/sn/snes9x/package.nix
index 58190714dc9b..5539a8e62f20 100644
--- a/pkgs/by-name/sn/snes9x/package.nix
+++ b/pkgs/by-name/sn/snes9x/package.nix
@@ -100,6 +100,11 @@ stdenv.mkDerivation (finalAttrs: {
     ];
 
   postPatch = lib.optionalString withGtk ''
+    # Give jma SYSTEM_ZIP so it includes the system minizip headers.
+    substituteInPlace gtk/CMakeLists.txt \
+      --replace-fail 'target_include_directories(jma PRIVATE' 'target_compile_definitions(jma PRIVATE ''${DEFINES})
+    target_include_directories(jma PRIVATE'
+
     # Please remove after snes9x > 1.63.  Fixed by upstream:
     # https://github.com/snes9xgit/snes9x/commit/a4b4b98fffbde417ad550480021db89f18f11a5d.patch
     substituteInPlace external/SPIRV-Cross/CMakeLists.txt \
