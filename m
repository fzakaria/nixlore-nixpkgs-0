From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terminus-rs: init at 3.8.0
Date: Sun, 20 Sep 2026 10:49:06 +0000
Message-ID: <565204.patch.339e12a2883a@nixpkgs.nixlore.dev>
In-Reply-To: <565204@nixpkgs.nixlore.dev>
References: <565204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565204/commits/339e12a2883ad5b8c0904f361eaab8cc2fd50d0b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Command-line tool for auditing web accessibility

https://github.com/gbiagomba/Terminus
---
 pkgs/by-name/te/terminus-rs/package.nix | 46 +++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/te/terminus-rs/package.nix

diff --git a/pkgs/by-name/te/terminus-rs/package.nix b/pkgs/by-name/te/terminus-rs/package.nix
new file mode 100644
index 000000000000..e2942c48f998
--- /dev/null
+++ b/pkgs/by-name/te/terminus-rs/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  fetchFromGitHub,
+  nix-update-script,
+  pkg-config,
+  rustPlatform,
+  sqlite,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "terminus-rs";
+  version = "3.8.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "gbiagomba";
+    repo = "Terminus";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-i0hIZUV4EryduZvs56fu1pQDs8QIy5s1zBOF1m/gmwk=";
+  };
+
+  cargoHash = "sha256-bru1S9hzdrQ2XqFvBIbDMEQ6778ZmWlOrfLIdvyJWYw=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ sqlite ];
+
+  env = {
+    LIBSQLITE3_SYS_USE_PKG_CONFIG = true;
+    # reqwest's http3 feature is unstable and requires an explicit opt-in
+    RUSTFLAGS = "--cfg reqwest_unstable";
+  };
+
+  __darwinAllowLocalNetworking = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Command-line tool for auditing web accessibility";
+    homepage = "https://github.com/gbiagomba/Terminus";
+    changelog = "https://github.com/gbiagomba/Terminus/blob/${finalAttrs.src.rev}/CHANGELOG.MD";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "terminus";
+  };
+})
