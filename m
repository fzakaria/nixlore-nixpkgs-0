From: "Fredrik Averpil" <fredrik.averpil@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] claudeline: init at 0.23.0
Date: Thu, 23 Apr 2026 16:27:59 +0000
Message-ID: <512829.patch.a478dc036a4d@nixpkgs.nixlore.dev>
In-Reply-To: <512829@nixpkgs.nixlore.dev>
References: <512829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512829/commits/a478dc036a4d9b40eed81007a61ffc5aabe7e2b8
X-GitHub-Login: fredrikaverpil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/claudeline/package.nix | 42 ++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/cl/claudeline/package.nix

diff --git a/pkgs/by-name/cl/claudeline/package.nix b/pkgs/by-name/cl/claudeline/package.nix
new file mode 100644
index 000000000000..359715ca1404
--- /dev/null
+++ b/pkgs/by-name/cl/claudeline/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "claudeline";
+  version = "0.23.0";
+
+  src = fetchFromGitHub {
+    owner = "fredrikaverpil";
+    repo = "claudeline";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-VogE3MAc/EGdokvm/bThqH/gJ/sJXV9FR8JBWjgF7LE=";
+  };
+
+  vendorHash = null;
+
+  subPackages = [ "." ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Minimalistic Claude Code status line";
+    homepage = "https://github.com/fredrikaverpil/claudeline";
+    changelog = "https://github.com/fredrikaverpil/claudeline/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fredrikaverpil ];
+    mainProgram = "claudeline";
+    platforms = lib.platforms.unix;
+  };
+})
