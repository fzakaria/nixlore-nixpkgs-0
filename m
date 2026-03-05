From: "org-agenda-api" <org-agenda-api@localhost>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gws: init at 0.6.3
Date: Thu, 05 Mar 2026 07:37:41 +0000
Message-ID: <496806.patch.055bb318b1fe@nixpkgs.nixlore.dev>
In-Reply-To: <496806@nixpkgs.nixlore.dev>
References: <496806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496806/commits/055bb318b1fef88fdaaf057ac0a31bbf1aa64678
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gw/gws/package.nix | 44 +++++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/gw/gws/package.nix

diff --git a/pkgs/by-name/gw/gws/package.nix b/pkgs/by-name/gw/gws/package.nix
new file mode 100644
index 000000000000..1e6d45cc66b8
--- /dev/null
+++ b/pkgs/by-name/gw/gws/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  dbus,
+  apple-sdk_14,
+  darwinMinVersionHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "gws";
+  version = "0.6.3";
+
+  src = fetchFromGitHub {
+    owner = "googleworkspace";
+    repo = "cli";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-8vRBW7RUwHHAvAiF8WahkRh0pH205UiuJloY0DgFwLM=";
+  };
+
+  cargoHash = "sha256-tIJikoRFbUYYlkOjfWoPogoB+yhY80TTtSzEXgSEP8A=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs =
+    lib.optionals stdenv.hostPlatform.isLinux [ dbus ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      apple-sdk_14
+      (darwinMinVersionHook "10.15")
+    ];
+
+  doCheck = false;
+
+  meta = {
+    description = "One CLI for all of Google Workspace";
+    homepage = "https://github.com/googleworkspace/cli";
+    changelog = "https://github.com/googleworkspace/cli/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    mainProgram = "gws";
+    maintainers = with lib.maintainers; [ imalison ];
+  };
+})
