From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.phe: fix metadata check by patching version
Date: Wed, 11 Nov 2026 12:58:41 +0000
Message-ID: <586702.patch.e5782dbf99e7@nixpkgs.nixlore.dev>
In-Reply-To: <586702@nixpkgs.nixlore.dev>
References: <586702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586702/commits/e5782dbf99e794959dcbc7ed03e24525efd818ee
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/phe/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/phe/default.nix b/pkgs/development/python-modules/phe/default.nix
index 5c3e4e2a345d..fb53585bee0f 100644
--- a/pkgs/development/python-modules/phe/default.nix
+++ b/pkgs/development/python-modules/phe/default.nix
@@ -19,6 +19,12 @@ buildPythonPackage (finalAttrs: {
   # https://github.com/data61/python-paillier/issues/51
   disabled = isPyPy || !isPy3k;
 
+  # upstream did not update the version string in 1.5.1
+  postPatch = ''
+    substituteInPlace phe/__about__.py \
+      --replace-fail "1.5.0" "$version"
+  '';
+
   src = fetchFromGitHub {
     owner = "data61";
     repo = "python-paillier";
