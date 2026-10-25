From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.docling-serve: relax websockets
Date: Sun, 25 Oct 2026 12:10:32 +0000
Message-ID: <578777.patch.7db3257284eb@nixpkgs.nixlore.dev>
In-Reply-To: <578777@nixpkgs.nixlore.dev>
References: <578777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578777/commits/7db3257284eb70f2ff14ca7a025e906b30069116
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/docling-serve/default.nix           | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/docling-serve/default.nix b/pkgs/development/python-modules/docling-serve/default.nix
index c9182ecaa97b..bde5bc7cc9fe 100644
--- a/pkgs/development/python-modules/docling-serve/default.nix
+++ b/pkgs/development/python-modules/docling-serve/default.nix
@@ -61,14 +61,16 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-sYpi7vgeUH2xw2Jq8Rgou8SsS8aq+TWgq29gqv/xNnU=";
   };
 
-  build-system = [
-    hatchling
-  ];
-
   pythonRelaxDeps = [
     "fastapi"
     "opentelemetry-instrumentation-fastapi"
+    "websockets"
   ];
+
+  build-system = [
+    hatchling
+  ];
+
   dependencies = [
     docling-core
     docling-jobkit
