From: "Nicholas DeTello" <48835536+Nickdom1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obd-drift-monitor: init at 0.1.0
Date: Sun, 09 Aug 2026 00:53:00 +0000
Message-ID: <550660.patch.c4b1f6dcf47f@nixpkgs.nixlore.dev>
In-Reply-To: <550660@nixpkgs.nixlore.dev>
References: <550660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550660/commits/c4b1f6dcf47fe960e217c33bcb3e094070de3f2f
X-GitHub-Login: Nickdom1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Anthropic), primary model Claude Opus 4.8 (claude-opus-4-8)
---
 maintainers/maintainer-list.nix               |  5 ++
 pkgs/by-name/ob/obd-drift-monitor/package.nix | 46 +++++++++++++++++++
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/ob/obd-drift-monitor/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8480a2f42314..488546b37e1f 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -20284,6 +20284,11 @@
     github = "NickCao";
     githubId = 15247171;
   };
+  nickdom1 = {
+    name = "Nicholas DeTello";
+    github = "Nickdom1";
+    githubId = 48835536;
+  };
   nickhu = {
     email = "me@nickhu.co.uk";
     github = "NickHu";
diff --git a/pkgs/by-name/ob/obd-drift-monitor/package.nix b/pkgs/by-name/ob/obd-drift-monitor/package.nix
new file mode 100644
index 000000000000..72f62f85e2cc
--- /dev/null
+++ b/pkgs/by-name/ob/obd-drift-monitor/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "obd-drift-monitor";
+  version = "0.1.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Nickdom1";
+    repo = "obd-drift-monitor";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-1BKXwmPFb1DSYm81/d70kP4hatyCPNEJKPkcK2ZBpOo=";
+  };
+
+  # The decoder is a Cargo workspace living in a subdirectory of the project repo.
+  sourceRoot = "${finalAttrs.src.name}/pkgs/decode-rs";
+
+  cargoHash = "sha256-XVuhSIUQymWbqjwcOvQN5TcWBB3DluyFNEtRGC1JZSg=";
+
+  meta = {
+    description = "Monitor OBD-II self-diagnostic sensor readings over time to reveal drift";
+    longDescription = ''
+      OBD Drift Monitor turns the results of a vehicle's built-in self-diagnostics
+      (OBD-II Mode 06 on-board monitor tests, plus Mode 01 live PIDs) into a time
+      series, so a sensor slowly drifting toward its pass/fail limits over weeks or
+      months becomes visible as a trend long before it trips a fault code. It
+      answers "how has this sensor changed over the last six months?" rather than
+      only "how is the car doing right now?" that a snapshot scan tool provides.
+
+      Readings are captured at the CAN-bus level and turned into structured,
+      limit-scaled values by decoderd, the project's small native decode engine
+      (JSON lines in, decoded monitor/PID values out) — the executable this
+      package provides and the same one deployed in the monitor's pipeline.
+    '';
+    homepage = "https://github.com/Nickdom1/obd-drift-monitor";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ nickdom1 ];
+    mainProgram = "decoderd";
+    platforms = lib.platforms.all;
+  };
+})
