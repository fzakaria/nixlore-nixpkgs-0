From: "rwxd" <git@rwxd.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] oxidized-exporter: init at 1.0.3
Date: Wed, 04 Feb 2026 15:32:11 +0000
Message-ID: <486949.patch.b213f6bb3c26@nixpkgs.nixlore.dev>
In-Reply-To: <486949@nixpkgs.nixlore.dev>
References: <486949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486949/commits/b213f6bb3c26943fe8537c650ed94ddfeef3d826
X-GitHub-Login: rwxd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ox/oxidized-exporter/package.nix | 27 +++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/ox/oxidized-exporter/package.nix

diff --git a/pkgs/by-name/ox/oxidized-exporter/package.nix b/pkgs/by-name/ox/oxidized-exporter/package.nix
new file mode 100644
index 000000000000..40ab896b3d77
--- /dev/null
+++ b/pkgs/by-name/ox/oxidized-exporter/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "oxidized-exporter";
+  version = "1.0.3";
+
+  src = fetchFromGitHub {
+    owner = "akquinet";
+    repo = "oxidized-exporter";
+    rev = "v${version}";
+    hash = "sha256-xqNhstsNglYhIQvFbKPU7KTgRNHySwqWOgsazTmWzns=";
+  };
+
+  vendorHash = "sha256-+PwVigu/9rDkFlGtgr+OOL+N+EOgcLab2Rla33HYBGI=";
+
+  meta = {
+    description = "Prometheus exporter for Oxidized";
+    homepage = "https://github.com/akquinet/oxidized-exporter";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ rwxd ];
+    mainProgram = "oxidized-exporter";
+  };
+}
