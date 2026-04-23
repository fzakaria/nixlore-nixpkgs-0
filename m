From: "nemeott" <123220311+nemeott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] turm: init at 0.14.0
Date: Thu, 23 Apr 2026 17:13:05 +0000
Message-ID: <512842.patch.b436c5d0bcdf@nixpkgs.nixlore.dev>
In-Reply-To: <512842@nixpkgs.nixlore.dev>
References: <512842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512842/commits/b436c5d0bcdf96daae75c7a50f87a3f53c3f8b35
X-GitHub-Login: nemeott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/turm/package.nix | 33 ++++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/tu/turm/package.nix

diff --git a/pkgs/by-name/tu/turm/package.nix b/pkgs/by-name/tu/turm/package.nix
new file mode 100644
index 000000000000..7ceb8a6f6f4f
--- /dev/null
+++ b/pkgs/by-name/tu/turm/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "turm";
+  version = "0.14.0";
+
+  src = fetchFromGitHub {
+    owner = "karimknaebel";
+    repo = "turm";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-K83jfPQORE0MQiyeHfWxtp1BhVAS15o3sbd5Vp75GCU=";
+  };
+
+  cargoHash = "sha256-G9CeueyNB+jJ1veAb80m3uRBHhJ15jc0y4rxO2Rvuhs=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "TUI for the Slurm Workload Manager";
+    homepage = "https://github.com/karimknaebel/turm";
+    changelog = "https://github.com/karimknaebel/turm/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ nemeott ];
+    mainProgram = "turm";
+  };
+})
