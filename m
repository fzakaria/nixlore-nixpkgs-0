From: "M0ustach3" <37956764+M0ustach3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] eduvpn-daemon: init at 3.3.1
Date: Thu, 24 Jul 2025 16:04:44 +0000
Message-ID: <428103.patch.55edeef84715@nixpkgs.nixlore.dev>
In-Reply-To: <428103@nixpkgs.nixlore.dev>
References: <428103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428103/commits/55edeef847157195b8adbd426b2f1a02f5ce0cf0
X-GitHub-Login: M0ustach3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/eduvpn-daemon/package.nix | 40 +++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/ed/eduvpn-daemon/package.nix

diff --git a/pkgs/by-name/ed/eduvpn-daemon/package.nix b/pkgs/by-name/ed/eduvpn-daemon/package.nix
new file mode 100644
index 000000000000..5d6509816cd7
--- /dev/null
+++ b/pkgs/by-name/ed/eduvpn-daemon/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitea,
+  nix-update-script,
+}:
+
+buildGoModule rec {
+  pname = "eduvpn-daemon";
+  version = "3.3.1";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "eduVPN";
+    repo = "vpn-daemon";
+    tag = version;
+    hash = "sha256-tRdXc5sP8yInRMn6HFUf17ABIV1/mhugCH++TxuLcBw=";
+  };
+
+  vendorHash = "sha256-KcLwKZFg9e6eLFoYFiE7DpPN7wQa5wNl8+5B3MDe8S4=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "OpenVPN & WireGuard Management Daemon";
+    homepage = "https://${src.domain}/${src.owner}/${src.repo}";
+    license = lib.licenses.mit;
+    changelog = "https://${src.domain}/${src.owner}/${src.repo}/src/tag/${version}/CHANGES.md";
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [
+      m0ustach3
+    ];
+    mainProgram = "vpn-daemon";
+  };
+}
