From: "mex" <97061690+devcheckra1n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bytefetch: init at 1.0.0
Date: Thu, 03 Sep 2026 22:16:59 +0000
Message-ID: <559673.patch.c704f94d3b6f@nixpkgs.nixlore.dev>
In-Reply-To: <559673@nixpkgs.nixlore.dev>
References: <559673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559673/commits/c704f94d3b6f91498cff72e2ff1d82bfddce8996
X-GitHub-Login: devcheckra1n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5)
---
 pkgs/by-name/by/bytefetch/package.nix | 47 +++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/by/bytefetch/package.nix

diff --git a/pkgs/by-name/by/bytefetch/package.nix b/pkgs/by-name/by/bytefetch/package.nix
new file mode 100644
index 000000000000..f8e60d8f78ba
--- /dev/null
+++ b/pkgs/by-name/by/bytefetch/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitea,
+  testers,
+  bytefetch,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "bytefetch";
+  version = "1.0.0";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "devcheckra1n";
+    repo = "bytefetch";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ikTzuu4JxQrASSwGH/FWlzWidTpdEnPeAcrUjmazpCE=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+  enableParallelBuilding = true;
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm555 bytefetch $out/bin/bytefetch
+    runHook postInstall
+  '';
+
+  passthru.tests.version = testers.testVersion { package = bytefetch; };
+
+  meta = {
+    description = "Small, fast system information tool";
+    longDescription = ''
+      bytefetch prints the system information a fetch tool normally shows
+      without starting a subprocess, reading everything from sysctl,
+      IORegistry, /proc, /sys and getifaddrs and emitting it in a single
+      write. The output is configurable through ~/.config/bytefetch/config.
+    '';
+    homepage = "https://codeberg.org/devcheckra1n/bytefetch";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "bytefetch";
+    maintainers = with lib.maintainers; [ devcheckra1n ];
+    platforms = lib.platforms.darwin ++ lib.platforms.linux;
+  };
+})
