From: "Quentin JOLY" <github@une-pause-cafe.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] talosctl: init at 0.0.3
Date: Sun, 22 Mar 2026 08:18:50 +0000
Message-ID: <502138.patch.90b17a03f667@nixpkgs.nixlore.dev>
In-Reply-To: <502138@nixpkgs.nixlore.dev>
References: <502138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502138/commits/90b17a03f667199c8f2c6b476e883957e7d20078
X-GitHub-Login: qjoly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/talosctl-oidc/package.nix | 37 +++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/ta/talosctl-oidc/package.nix

diff --git a/pkgs/by-name/ta/talosctl-oidc/package.nix b/pkgs/by-name/ta/talosctl-oidc/package.nix
new file mode 100644
index 000000000000..2fb6cf4761d7
--- /dev/null
+++ b/pkgs/by-name/ta/talosctl-oidc/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "talosctl-oidc";
+  version = "0.0.3";
+
+  src = fetchFromGitHub {
+    owner = "qjoly";
+    repo = "talosctl-oidc";
+    rev = "v${version}";
+    hash = "sha256-U4y9cKjspXwxOBdYad3NiDfZmmnVSoyIURy0uF+8fqM=";
+  };
+
+  vendorHash = "sha256-hpQ+Bvppu+8x8+Fd/y6A47E4zgBNx/ZK74Z7ZI/aW8o=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${version}"
+    "-X main.commit=v${version}"
+    "-X main.date=unknown"
+  ];
+
+  meta = with lib; {
+    description = "OIDC certificate exchange server and client for Talos Linux";
+    homepage = "https://github.com/qjoly/talosctl-oidc";
+    changelog = "https://github.com/qjoly/talosctl-oidc/releases/tag/v${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ qjoly ];
+    mainProgram = "talosctl-oidc";
+    platforms = platforms.linux ++ platforms.darwin;
+  };
+}
