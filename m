From: "Charlotte Hartmann Paludo" <git@charlotteharludo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.windrose-card: init at 2.7.0
Date: Mon, 19 Oct 2026 11:39:02 +0000
Message-ID: <575967.patch.19cfa30b506d@nixpkgs.nixlore.dev>
In-Reply-To: <575967@nixpkgs.nixlore.dev>
References: <575967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575967/commits/19cfa30b506d3620915cd22aa69e2672323445ce
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../windrose-card/package.nix                 | 52 +++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/windrose-card/package.nix

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/windrose-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/windrose-card/package.nix
new file mode 100644
index 000000000000..150caa96a1b4
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/windrose-card/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "windrose-card";
+  version = "2.7.0";
+
+  src = fetchFromGitHub {
+    owner = "aukedejong";
+    repo = "lovelace-windrose-card";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-hnrhMCKCJRZXWVs7vW4RjHqOwvwOXmxmGqT0zzqz8cU=";
+  };
+
+  npmDepsHash = "sha256-lqp6U4HY/oHuiJnd5b7bULmBApij003YY5Pse9d6CI4=";
+
+  npmBuildScript = "esbuild";
+
+  doCheck = true;
+
+  # the `test` script is a placeholder, run jest directly
+  checkPhase = ''
+    runHook preCheck
+
+    # FullTimeMatcher tests were not updated for the v2.0.0 rewrite of the matcher
+    npx jest --testPathIgnorePatterns FullTimeMatcher
+
+    runHook postCheck
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 build/windrose-card.js $out/windrose-card.js
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Home Assistant Lovelace card showing wind speed and direction in a windrose diagram";
+    homepage = "https://github.com/aukedejong/lovelace-windrose-card";
+    changelog = "https://github.com/aukedejong/lovelace-windrose-card/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ charludo ];
+  };
+})
