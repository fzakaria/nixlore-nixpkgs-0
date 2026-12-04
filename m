From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] seriesoftubes: init at 5.12.0
Date: Fri, 04 Dec 2026 19:06:23 +0000
Message-ID: <597609.patch.044f54f1d374@nixpkgs.nixlore.dev>
In-Reply-To: <597609@nixpkgs.nixlore.dev>
References: <597609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597609/commits/044f54f1d3749b085178aabd0802da75205c3be2
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seriesoftubes/package.nix | 44 +++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/se/seriesoftubes/package.nix

diff --git a/pkgs/by-name/se/seriesoftubes/package.nix b/pkgs/by-name/se/seriesoftubes/package.nix
new file mode 100644
index 000000000000..671ebb34893a
--- /dev/null
+++ b/pkgs/by-name/se/seriesoftubes/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  gitUpdater,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "seriesoftubes";
+  version = "5.12.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "fjaeckel";
+    repo = "seriesoftubes";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ctML5DaNRxJVlw5I1ZsVxb2f7OWmast0rCUZgLZEZIo=";
+  };
+
+  npmDepsHash = "sha256-z5xUa5gNUNxxonw70eaCcvV+Qaqg6YroR8gCGwpEe70=";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/seriesoftubes
+    cp -r _site/. $out/share/seriesoftubes/
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = gitUpdater { };
+
+  meta = {
+    description = ''
+      Cartoon browser game about how the internet really works:
+      lay fiber and subsea cables, peer at IXPs, bill on the 95th percentile
+      and survive backhoes, sharks and route leaks on your way to Tier 1
+    '';
+    homepage = "https://seriesoftub.es/";
+    changelog = "https://github.com/fjaeckel/seriesoftubes/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ felbinger ];
+  };
+})
