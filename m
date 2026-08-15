From: "chillcicada" <2210227279@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mosh-catty: init at 0.1.8
Date: Sat, 15 Aug 2026 11:24:08 +0000
Message-ID: <552952.patch.85e2f11321e3@nixpkgs.nixlore.dev>
In-Reply-To: <552952@nixpkgs.nixlore.dev>
References: <552952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552952/commits/85e2f11321e3701bb8fc4f1b2f1760fbfe41b1ce
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mosh-catty/package.nix | 36 ++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/mo/mosh-catty/package.nix

diff --git a/pkgs/by-name/mo/mosh-catty/package.nix b/pkgs/by-name/mo/mosh-catty/package.nix
new file mode 100644
index 000000000000..be4c2af5adc2
--- /dev/null
+++ b/pkgs/by-name/mo/mosh-catty/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "mosh-catty";
+  version = "0.1.8";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "binaricat";
+    repo = "MoshCatty";
+    tag = "moshcatty-${finalAttrs.version}";
+    hash = "sha256-o+ObAwLRTWHCRo309fke6SmLG1xy9ZtKxhqDnU3Qa9s=";
+  };
+
+  cargoHash = "sha256-NElulYceiLjGhg9qmYWkT6kUyhhCyH4yce5tjDa3uv0=";
+
+  __darwinAllowLocalNetworking = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Pure Rust Mosh client, wire-compatible with stock mosh-server";
+    homepage = "https://github.com/binaricat/MoshCatty";
+    changelog = "https://github.com/binaricat/MoshCatty/releases/tag/${finalAttrs.src.tag}";
+    mainProgram = "mosh-client";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ chillcicada ];
+  };
+})
