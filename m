From: "znaniye" <zn4niye@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcovr: fix
Date: Fri, 29 Aug 2025 11:35:37 +0000
Message-ID: <438228.patch.71d4e501c8cd@nixpkgs.nixlore.dev>
In-Reply-To: <438228@nixpkgs.nixlore.dev>
References: <438228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438228/commits/71d4e501c8cde2758cbfcdf7913c956fce0bc4bd
X-GitHub-Login: znaniye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gc/gcovr/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/gc/gcovr/package.nix b/pkgs/by-name/gc/gcovr/package.nix
index a03238dddedd..22f796de7838 100644
--- a/pkgs/by-name/gc/gcovr/package.nix
+++ b/pkgs/by-name/gc/gcovr/package.nix
@@ -22,6 +22,10 @@ python3Packages.buildPythonPackage rec {
   preBuild = ''
     substituteInPlace pyproject.toml \
       --replace-fail "hatchling==1.26.1" "hatchling"
+    substituteInPlace pyproject.toml \
+      --replace-fail "hatch-fancy-pypi-readme==24.1.0" "hatch-fancy-pypi-readme>=24.1.0"
+    substituteInPlace pyproject.toml \
+      --replace-fail "hatch-vcs==0.4.0" "hatch-vcs>=0.4.0"
   '';
 
   dependencies =
