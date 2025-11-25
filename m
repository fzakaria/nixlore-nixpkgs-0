From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.numpy-typing-compat: relax `uv_build` constraint
Date: Tue, 25 Nov 2025 17:42:39 +0000
Message-ID: <465001.patch.8d9f35999314@nixpkgs.nixlore.dev>
In-Reply-To: <465001@nixpkgs.nixlore.dev>
References: <465001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465001/commits/8d9f3599931417605c86c7d4558ab4e9659973ff
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 71bb7293917bcf475d00c13eaa27c926686195cf)
---
 .../python-modules/numpy-typing-compat/default.nix           | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/numpy-typing-compat/default.nix b/pkgs/development/python-modules/numpy-typing-compat/default.nix
index 65be52b9dc8f..9015e25826b7 100644
--- a/pkgs/development/python-modules/numpy-typing-compat/default.nix
+++ b/pkgs/development/python-modules/numpy-typing-compat/default.nix
@@ -17,6 +17,11 @@ buildPythonPackage rec {
     hash = "sha256-cug9U1tjXWaLpzFeQ66AvhRppvrqb8ltMSUW85s9j6U=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail '"uv_build>=0.8.11,<0.9.0"' '"uv_build>=0.8.11"'
+  '';
+
   build-system = [
     uv-build
   ];
