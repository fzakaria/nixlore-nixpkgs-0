From: "unvalley" <kirohi.code@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rt-cli: init at 0.1.9
Date: Thu, 26 Feb 2026 14:41:31 +0000
Message-ID: <494391.patch.90add3310f70@nixpkgs.nixlore.dev>
In-Reply-To: <494391@nixpkgs.nixlore.dev>
References: <494391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494391/commits/90add3310f707543c6b6d72338973314e62544a5
X-GitHub-Login: unvalley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rt/rt-cli/package.nix | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/rt/rt-cli/package.nix

diff --git a/pkgs/by-name/rt/rt-cli/package.nix b/pkgs/by-name/rt/rt-cli/package.nix
new file mode 100644
index 000000000000..9075a74dbede
--- /dev/null
+++ b/pkgs/by-name/rt/rt-cli/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "rt-cli";
+  version = "0.1.9";
+
+  src = fetchFromGitHub {
+    owner = "unvalley";
+    repo = "rt";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-Y3QWpYrAkWymI+s24YJFtpIXy9QGAksU68OOlgp0DdA=";
+  };
+
+  cargoHash = "sha256-LN/5qSLpFZqiZrMPufPbCvjb9dRTewxROb03thPXVhk=";
+
+  meta = {
+    description = "Run tasks interactively, no matter task runners";
+    homepage = "https://github.com/unvalley/rt";
+    changelog = "https://github.com/unvalley/rt/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ unvalley ];
+    mainProgram = "rt";
+  };
+})
