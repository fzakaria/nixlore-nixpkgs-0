From: "Heitor Pascoal de Bittencourt" <heitorpbittencourt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tcping-rs: init at 1.2.18
Date: Wed, 16 Jul 2025 20:46:20 +0000
Message-ID: <425909.patch.3d0a214d1e98@nixpkgs.nixlore.dev>
In-Reply-To: <425909@nixpkgs.nixlore.dev>
References: <425909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425909/commits/3d0a214d1e9818a952f518154959aec772207000
X-GitHub-Login: heitorPB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Heitor Pascoal de Bittencourt <heitorpbittencourt@gmail.com>
---
 pkgs/by-name/tc/tcping-rs/package.nix | 34 +++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/tc/tcping-rs/package.nix

diff --git a/pkgs/by-name/tc/tcping-rs/package.nix b/pkgs/by-name/tc/tcping-rs/package.nix
new file mode 100644
index 000000000000..ed6387ea07ff
--- /dev/null
+++ b/pkgs/by-name/tc/tcping-rs/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "tcping-rs";
+  version = "1.2.18";
+
+  src = fetchFromGitHub {
+    owner = "lvillis";
+    repo = "tcping-rs";
+    tag = version;
+    hash = "sha256-G9LZ9XlIl/JYji/GgznQnIbnV83qi9kZqCkaZJ0kENI=";
+  };
+
+  cargoHash = "sha256-INbXvNfn3vmXzZgaDUwl1wgbQ2wVQcCP0ZV2dpZedQY=";
+
+  checkFlags = [
+    # This test requires external network access
+    "--skip=resolve_domain"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "TCP Ping (tcping) Utility for Port Reachability";
+    homepage = "https://github.com/lvillis/tcping-rs";
+    license = lib.licenses.mit;
+    mainProgram = "tcping";
+    maintainers = with lib.maintainers; [ heitorPB ];
+  };
+}
