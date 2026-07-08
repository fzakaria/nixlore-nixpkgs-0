From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gilt-rs: init at 0.3.6
Date: Wed, 08 Jul 2026 13:32:33 +0000
Message-ID: <539611.patch.127eb4360574@nixpkgs.nixlore.dev>
In-Reply-To: <539611@nixpkgs.nixlore.dev>
References: <539611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539611/commits/127eb4360574ab832ab72a1d4348ee59b9a5ba80
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gilt-rs/package.nix | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/gi/gilt-rs/package.nix

diff --git a/pkgs/by-name/gi/gilt-rs/package.nix b/pkgs/by-name/gi/gilt-rs/package.nix
new file mode 100644
index 000000000000..bd6d74053f5d
--- /dev/null
+++ b/pkgs/by-name/gi/gilt-rs/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "gilt-rs";
+  version = "0.3.6";
+
+  src = fetchFromGitHub {
+    owner = "simonhollingshead";
+    repo = "gilt-rs";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-rW5uHRqGq8CBl+4eZo/1W0T7km+mRI2oFN0FU30To8Q=";
+  };
+
+  cargoHash = "sha256-oVHNBg6umFsPWBVIZEMBc6AB1SFqHMAxwuTa3cIyKjE=";
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Tool for calculating which UK Gilt will give the best return if held to maturity";
+    homepage = "https://github.com/simonhollingshead/gilt-rs";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ambroisie ];
+  };
+})
