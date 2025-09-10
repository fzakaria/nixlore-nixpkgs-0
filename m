From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.material-you-utilities: init at 2.0.12
Date: Wed, 10 Sep 2025 04:01:00 +0000
Message-ID: <441665.patch.bda6c0d9ad33@nixpkgs.nixlore.dev>
In-Reply-To: <441665@nixpkgs.nixlore.dev>
References: <441665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441665/commits/bda6c0d9ad33ee1f79ada5f9d864e95ee1428ba3
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../material-you-utilities/package.nix        | 44 +++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/material-you-utilities/package.nix

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/material-you-utilities/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/material-you-utilities/package.nix
new file mode 100644
index 000000000000..4d660cef0dd2
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/material-you-utilities/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+}:
+
+buildNpmPackage rec {
+  pname = "material-you-utilities";
+  version = "2.0.12";
+
+  src = fetchFromGitHub {
+    owner = "Nerwyn";
+    repo = "material-you-utilities";
+    tag = version;
+    hash = "sha256-R93jv6r6pEe/2t+2RntMzykvH/tNikm79mWYyYnfgyk=";
+  };
+
+  npmDepsHash = "sha256-xSlEkYqeq0DLttwlqYKh02B6nW96aENC6C6cuIQCInU=";
+
+  postPatch = ''
+    # Remove git dependency from rspack config
+    substituteInPlace rspack.config.js \
+      --replace-fail "execSync('git branch --show-current').toString().trim() == 'main'" "false"
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out
+    cp dist/material-you-utilities.min.js $out/
+
+    runHook postInstall
+  '';
+
+  passthru.entrypoint = "material-you-utilities.min.js";
+
+  meta = {
+    description = "Material Design 3 color theme generation and Home Assistant component modification";
+    homepage = "https://github.com/Nerwyn/material-you-utilities";
+    changelog = "https://github.com/Nerwyn/material-you-utilities/releases/tag/${version}";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
