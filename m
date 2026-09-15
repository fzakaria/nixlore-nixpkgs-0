From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-graph: init at 0.0.6
Date: Tue, 15 Sep 2026 20:56:43 +0000
Message-ID: <563704.patch.48b828d0ec08@nixpkgs.nixlore.dev>
In-Reply-To: <563704@nixpkgs.nixlore.dev>
References: <563704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563704/commits/48b828d0ec08b1fb8efc8b462f417d88db682c37
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/by-name/ni/nix-graph/package.nix | 34 +++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/ni/nix-graph/package.nix

diff --git a/pkgs/by-name/ni/nix-graph/package.nix b/pkgs/by-name/ni/nix-graph/package.nix
new file mode 100644
index 000000000000..43af6d18349a
--- /dev/null
+++ b/pkgs/by-name/ni/nix-graph/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "nix-graph";
+  version = "0.0.6";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "AlexAntonik";
+    repo = "nix-graph";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-YyXtVTBExTTOMv1eqYlhzbAhPqkdHKqO3f7y9C/Sq9k=";
+  };
+
+  vendorHash = null;
+  env.CGO_ENABLED = "0";
+  ldflags = [
+    "-s"
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  meta = {
+    homepage = "https://github.com/AlexAntonik/nix-graph";
+    description = "Interactive TUI viewer for Nix dependency graphs";
+    license = lib.licenses.mit;
+    mainProgram = "nix-graph";
+    maintainers = with lib.maintainers; [ AlexAntonik ];
+    platforms = lib.platforms.unix;
+  };
+})
