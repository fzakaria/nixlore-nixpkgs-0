From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.streamlit-folium: migrate to finalAttrs
Date: Mon, 12 Jan 2026 00:54:02 +0000
Message-ID: <479193.patch.9c83dc7b3459@nixpkgs.nixlore.dev>
In-Reply-To: <479193@nixpkgs.nixlore.dev>
References: <479193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479193/commits/9c83dc7b345932e95b2697f88d86b1f6bb6f3b62
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/streamlit-folium/default.nix           | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/streamlit-folium/default.nix b/pkgs/development/python-modules/streamlit-folium/default.nix
index 8e753b8aafb9..4d6cfe5e4263 100644
--- a/pkgs/development/python-modules/streamlit-folium/default.nix
+++ b/pkgs/development/python-modules/streamlit-folium/default.nix
@@ -13,7 +13,7 @@
   writableTmpDirAsHomeHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "streamlit-folium";
   version = "0.26.1";
   pyproject = true;
@@ -21,7 +21,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "randyzwitch";
     repo = "streamlit-folium";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-Q4drhYRh+iO/qg4AY2fDszGdUld2NS1CXTtCdOFl8wo=";
   };
 
@@ -61,8 +61,8 @@ buildPythonPackage rec {
   meta = {
     description = "Streamlit Component for rendering Folium maps";
     homepage = "https://github.com/randyzwitch/streamlit-folium";
-    changelog = "https://github.com/randyzwitch/streamlit-folium/releases/tag/${src.tag}";
+    changelog = "https://github.com/randyzwitch/streamlit-folium/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
