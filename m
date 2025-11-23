From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gallia: relax uv-build
Date: Sun, 23 Nov 2025 10:58:13 +0000
Message-ID: <464225.patch.e8765c3e8ac5@nixpkgs.nixlore.dev>
In-Reply-To: <464225@nixpkgs.nixlore.dev>
References: <464225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464225/commits/e8765c3e8ac52b9a23f2fa521f783ecfac1c1abb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gallia/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ga/gallia/package.nix b/pkgs/by-name/ga/gallia/package.nix
index 8204f924245a..450cf2b27a68 100644
--- a/pkgs/by-name/ga/gallia/package.nix
+++ b/pkgs/by-name/ga/gallia/package.nix
@@ -18,6 +18,11 @@ python3.pkgs.buildPythonApplication rec {
     hash = "sha256-CZsVd9ob4FHC9KeepK7OHWatVTJUiJEjqtaylhD+yS0=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.8.11,<0.9.0" "uv_build"
+  '';
+
   pythonRelaxDeps = [ "pydantic" ];
 
   build-system = with python3.pkgs; [ uv-build ];
