From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] music-assistant: require at least upstream package versions instead of relaxing almost all deps
Date: Fri, 27 Mar 2026 03:07:45 +0000
Message-ID: <503933.patch.6a13d037952a@nixpkgs.nixlore.dev>
In-Reply-To: <503933@nixpkgs.nixlore.dev>
References: <503933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503933/commits/6a13d037952afd3d037199bb47543aa9d59ba9cb
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/music-assistant/package.nix | 21 ++-------------------
 1 file changed, 2 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
index bf28c26fbe79..11bdffe8ba1e 100644
--- a/pkgs/by-name/mu/music-assistant/package.nix
+++ b/pkgs/by-name/mu/music-assistant/package.nix
@@ -86,7 +86,8 @@ python.pkgs.buildPythonApplication rec {
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "0.0.0" "${version}"
+      --replace-fail "0.0.0" "${version}" \
+      --replace-fail "==" ">="
 
     # get-mac is a deprecated alias of getmac since 2018
     substituteInPlace pyproject.toml \
@@ -108,24 +109,6 @@ python.pkgs.buildPythonApplication rec {
     setuptools
   ];
 
-  pythonRelaxDeps = [
-    "aiofiles"
-    "aiohttp"
-    "aiosqlite"
-    "certifi"
-    "colorlog"
-    "cryptography"
-    "getmac"
-    "mashumaro"
-    "numpy"
-    "orjson"
-    "pillow"
-    "podcastparser"
-    "pycares"
-    "xmltodict"
-    "zeroconf"
-  ];
-
   pythonRemoveDeps = [
     # no runtime dependency resolution
     "uv"
