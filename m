From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pandoc-ext-diagram: init at 1.2.0
Date: Thu, 13 Nov 2025 15:02:52 +0000
Message-ID: <461272.patch.6b9a10f4b22b@nixpkgs.nixlore.dev>
In-Reply-To: <461272@nixpkgs.nixlore.dev>
References: <461272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461272/commits/6b9a10f4b22ba7862d127ce26f7e26af4093e139
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/pa/pandoc-ext-diagram/package.nix | 35 +++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/pa/pandoc-ext-diagram/package.nix

diff --git a/pkgs/by-name/pa/pandoc-ext-diagram/package.nix b/pkgs/by-name/pa/pandoc-ext-diagram/package.nix
new file mode 100644
index 000000000000..877cf9e28f1f
--- /dev/null
+++ b/pkgs/by-name/pa/pandoc-ext-diagram/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "pandoc-ext-diagram";
+  version = "1.2.0";
+
+  src = fetchFromGitHub {
+    owner = "pandoc-ext";
+    repo = "diagram";
+    tag = "v1.2.0";
+    hash = "sha256-NuHru6uYewuFksWGlWkvQRc6NDC5S4mnnmJlDQbVF+c=";
+  };
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D ./_extensions/diagram/*.lua -t $out
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Generate diagrams from embedded code; supports Mermaid, Dot/GraphViz, PlantUML, Asymptote, D2, CeTZ, and TikZ";
+    homepage = "https://github.com/pandoc-ext/diagram";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ drupol ];
+    platforms = lib.platforms.all;
+  };
+}
