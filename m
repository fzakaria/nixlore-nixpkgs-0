From: "TadeasDitte" <tadeas.ditte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] svetovit: init at 1.3.0
Date: Sun, 04 Oct 2026 22:42:41 +0000
Message-ID: <570306.patch.c3c0a6812d74@nixpkgs.nixlore.dev>
In-Reply-To: <570306@nixpkgs.nixlore.dev>
References: <570306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570306/commits/c3c0a6812d74d672b8cd0453782ece3699eb3e5c
X-GitHub-Login: TadeasDitte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sv/svetovit/package.nix | 40 ++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/sv/svetovit/package.nix

diff --git a/pkgs/by-name/sv/svetovit/package.nix b/pkgs/by-name/sv/svetovit/package.nix
new file mode 100644
index 000000000000..2d19f31d1607
--- /dev/null
+++ b/pkgs/by-name/sv/svetovit/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "svetovit";
+  version = "1.3.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "TadeasDitte";
+    repo = "svetovit";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-5JWKt5UG0olcy2JQvBLN8F+xb2zJPAil4oiDjc0ZYEE=";
+  };
+
+  vendorHash = "sha256-08YXnImx6AYNyNWxWQ4CsfIMIkCriyfZmf3XgmeBkZ8=";
+
+  subPackages = [ "cmd/svetovit" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Vulnerability scanner for CMS installs and system packages, client to a Rozhanitsy server";
+    homepage = "https://github.com/TadeasDitte/svetovit";
+    changelog = "https://github.com/TadeasDitte/svetovit/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.agpl3Only;
+    mainProgram = "svetovit";
+    maintainers = with lib.maintainers; [ TadeasDitte ];
+  };
+})
