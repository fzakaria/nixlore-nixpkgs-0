From: "Paul Joubert" <paul@trespaul.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdfsink-rs: init at 0.2.18
Date: Tue, 27 Oct 2026 14:21:17 +0000
Message-ID: <579672.patch.202df80f6d4d@nixpkgs.nixlore.dev>
In-Reply-To: <579672@nixpkgs.nixlore.dev>
References: <579672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579672/commits/202df80f6d4dc51a955ef5504cb044b7b31d53f3
X-GitHub-Login: trespaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdfsink-rs/package.nix | 30 ++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/pd/pdfsink-rs/package.nix

diff --git a/pkgs/by-name/pd/pdfsink-rs/package.nix b/pkgs/by-name/pd/pdfsink-rs/package.nix
new file mode 100644
index 000000000000..1559c3a5e414
--- /dev/null
+++ b/pkgs/by-name/pd/pdfsink-rs/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "pdfsink-rs";
+  version = "0.2.18";
+
+  src = fetchFromGitHub {
+    owner = "clark-labs-inc";
+    repo = "pdfsink-rs";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-y0XdnL8n/WHWr2tbSP8NSdnZ57Ei0l8EAPfCFabhbk8=";
+  };
+
+  cargoHash = "sha256-U/KdjykbfThRZMPogjzEpGKcIndnvTDK/YOD5MnQBqI=";
+
+  meta = {
+    description = "Fast pure-Rust PDF extraction library";
+    homepage = "https://github.com/clark-labs-inc/pdfsink-rs";
+    changelog = "https://github.com/clark-labs-inc/pdfsink-rs/releases/tag/v${finalAttrs.version}";
+    mainProgram = "pdfsink-rs";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ trespaul ];
+  };
+})
