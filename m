From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rkik: init at 0.5.0
Date: Sun, 27 Jul 2025 04:00:11 +0000
Message-ID: <428757.patch.66c87bfce218@nixpkgs.nixlore.dev>
In-Reply-To: <428757@nixpkgs.nixlore.dev>
References: <428757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428757/commits/66c87bfce21887703785f0e96937a8b6b4fb640a
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rk/rkik/package.nix | 41 ++++++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/rk/rkik/package.nix

diff --git a/pkgs/by-name/rk/rkik/package.nix b/pkgs/by-name/rk/rkik/package.nix
new file mode 100644
index 000000000000..49caaa95ef36
--- /dev/null
+++ b/pkgs/by-name/rk/rkik/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "rkik";
+  version = "0.5.0";
+
+  src = fetchFromGitHub {
+    owner = "aguacero7";
+    repo = "rkik";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-MVNqc0IHFZTi3Vz1OeKeRrKbk4kcM3GvfTPajs+FHew=";
+  };
+
+  cargoHash = "sha256-CuFQFHN9O/bnZ32sQoj4aduLECpKmBXfJt5n0IH/5Tc=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Command-line tool for querying NTP servers and comparing clock offsets";
+    longDescription = ''
+      Most systems rely on a daemon (like chronyd or ntpd) to
+      synchronize time. But what if you just want to inspect the
+      current offset between your system clock and one or more NTP
+      servers — without root, without sync, and without installing
+      anything heavyweight?
+
+      RKIK is a Rust-based CLI tool designed for stateless and passive
+      NTP inspection, just as dig or ping are for DNS and ICMP.
+    '';
+    homepage = "https://github.com/aguacero7/rkik";
+    changelog = "https://github.com/aguacero7/rkik/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "rkik";
+  };
+})
