From: "Amadej Kastelic" <amadejkastelic7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ryelang: init at 0.2.86
Date: Mon, 07 Dec 2026 10:48:32 +0000
Message-ID: <598709.patch.682eddb674fc@nixpkgs.nixlore.dev>
In-Reply-To: <598709@nixpkgs.nixlore.dev>
References: <598709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598709/commits/682eddb674fc431a91d7ce411dd10be32f2fc557
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ry/ryelang/package.nix | 41 +++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/ry/ryelang/package.nix

diff --git a/pkgs/by-name/ry/ryelang/package.nix b/pkgs/by-name/ry/ryelang/package.nix
new file mode 100644
index 000000000000..ddfea6863cce
--- /dev/null
+++ b/pkgs/by-name/ry/ryelang/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "ryelang";
+  version = "0.2.86";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "refaktor";
+    repo = "rye";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-2lyYMTdxDKmw8EXd9G4OLu8ZjBJEnMES7Qvx1IaJ3/8=";
+  };
+
+  vendorHash = "sha256-XExmExVxivQhjD8Ttvl4uB03+eqKm4Tj7PqWMKMaXSs=";
+
+  subPackages = [ "." ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X"
+    "github.com/refaktor/rye/runner.Version=${finalAttrs.version}"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "High-level, dynamic programming language inspired by Rebol, Factor, Linux shells, and Go";
+    homepage = "https://ryelang.org/";
+    changelog = "https://github.com/refaktor/rye/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ amadejkastelic ];
+    mainProgram = "rye";
+  };
+})
