From: "Damian Moser" <damian.d.moser@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] grok-cli: init at 0.0.33
Date: Fri, 24 Oct 2025 11:01:39 +0000
Message-ID: <455196.patch.7f7f46cedd1a@nixpkgs.nixlore.dev>
In-Reply-To: <455196@nixpkgs.nixlore.dev>
References: <455196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455196/commits/7f7f46cedd1a65e6106ffda65f12bf978a39a9f6
X-GitHub-Login: madebydamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grok-cli/package.nix | 42 ++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/gr/grok-cli/package.nix

diff --git a/pkgs/by-name/gr/grok-cli/package.nix b/pkgs/by-name/gr/grok-cli/package.nix
new file mode 100644
index 000000000000..8c2455771374
--- /dev/null
+++ b/pkgs/by-name/gr/grok-cli/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  nodejs_latest,
+  runCommand,
+  grok-cli,
+}:
+
+buildNpmPackage rec {
+  pname = "grok-cli";
+  version = "0.0.33";
+
+  src = fetchFromGitHub {
+    owner = "superagent-ai";
+    repo = "grok-cli";
+    tag = "@vibe-kit/grok-cli@${version}";
+    hash = "sha256-4+be/H/LEMNxNTYHW7L4wDIKPm09yuYo4r08ZeBiJ4w=";
+  };
+
+  npmDepsHash = "sha256-Yl51fCnI3soQ4sGBg4dr+kVak8zYEkMTgyUKDaRK6N0=";
+
+  nativeBuildInputs = [ nodejs_latest ];
+
+  passthru.tests = {
+    help-command = runCommand "grok-help-test" { } ''
+      output="$(${grok-cli}/bin/grok --help)"
+      echo "$output" > $out
+
+      echo "$output" | grep -Eq "Usage: grok.+"
+    '';
+  };
+
+  meta = {
+    description = "AI agent CLI powered by Grok";
+    homepage = "https://github.com/superagent-ai/grok-cli";
+    license = lib.licenses.mit;
+    maintainers = with lib; [ maintainers.madebydamo ];
+    mainProgram = "grok";
+    platforms = lib.platforms.all;
+  };
+}
