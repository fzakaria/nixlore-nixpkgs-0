From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/21] python3Packages.opencv-python-headless: drop broken updateScript
Date: Tue, 10 Nov 2026 05:35:23 +0000
Message-ID: <585926.patch.a06e66952f5c@nixpkgs.nixlore.dev>
In-Reply-To: <585926@nixpkgs.nixlore.dev>
References: <585926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585926/commits/a06e66952f5c24f3938c27d943c6d91cabceb4ce
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 .../python-modules/opencv-python-headless/default.nix           | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/opencv-python-headless/default.nix b/pkgs/development/python-modules/opencv-python-headless/default.nix
index 7a379d39b879..d8dcd2130af3 100644
--- a/pkgs/development/python-modules/opencv-python-headless/default.nix
+++ b/pkgs/development/python-modules/opencv-python-headless/default.nix
@@ -8,6 +8,8 @@ mkPythonMetaPackage {
   inherit (opencv4) version;
   dependencies = [ opencv4 ];
   optional-dependencies = opencv4.optional-dependencies or { };
+  # No src of its own, the version comes from opencv4
+  passthru.updateScript = null;
   meta = {
     inherit (opencv4.meta) description homepage;
   };
