From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openhack: relax hatchling
Date: Sat, 14 Nov 2026 11:23:49 +0000
Message-ID: <588088.patch.7241505ab04e@nixpkgs.nixlore.dev>
In-Reply-To: <588088@nixpkgs.nixlore.dev>
References: <588088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588088/commits/7241505ab04edf3346bf9445f4d40f674332f2ee
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openhack/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/op/openhack/package.nix b/pkgs/by-name/op/openhack/package.nix
index e1d00ba8c1ac..5dfd23855f57 100644
--- a/pkgs/by-name/op/openhack/package.nix
+++ b/pkgs/by-name/op/openhack/package.nix
@@ -18,6 +18,11 @@ python3Packages.buildPythonApplication (finalAttrs: {
     hash = "sha256-vdjOjCeYXlwia1NBKkD94fPHjb4Ho/69NrCOLoz51No=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "hatchling>=1.31,<1.32" "hatchling"
+  '';
+
   build-system = with python3Packages; [ hatchling ];
 
   dependencies = with python3Packages; [
