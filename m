From: "Lucas" <keyruu@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jiratui: fix build with current uv-build
Date: Thu, 19 Mar 2026 19:06:59 +0000
Message-ID: <501389.patch.033fba688633@nixpkgs.nixlore.dev>
In-Reply-To: <501389@nixpkgs.nixlore.dev>
References: <501389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501389/commits/033fba6886330291dd589976c8518587efc8c97d
X-GitHub-Login: Keyruu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ji/jiratui/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ji/jiratui/package.nix b/pkgs/by-name/ji/jiratui/package.nix
index 72129143e74c..a9652114ab64 100644
--- a/pkgs/by-name/ji/jiratui/package.nix
+++ b/pkgs/by-name/ji/jiratui/package.nix
@@ -17,6 +17,11 @@ python3Packages.buildPythonApplication (finalAttrs: {
     hash = "sha256-b5bSMPnqHqpeFDl501gSun7G38OlhV/IMNMYXQT+j/4=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.9.2,<0.10.0" "uv_build>=0.9.2"
+  '';
+
   build-system = with python3Packages; [
     uv-build
   ];
