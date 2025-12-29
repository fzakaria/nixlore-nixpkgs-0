From: "lalalal" <l@lalala.ing>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xray-tun: init at 0.0.8
Date: Mon, 29 Dec 2025 22:46:38 +0000
Message-ID: <475169.patch.cf8e87305382@nixpkgs.nixlore.dev>
In-Reply-To: <475169@nixpkgs.nixlore.dev>
References: <475169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475169/commits/cf8e8730538253623df6c2d5e7f8464980d6f761
X-GitHub-Login: l4l4l4l4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xr/xray-tun/package.nix | 32 ++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/xr/xray-tun/package.nix

diff --git a/pkgs/by-name/xr/xray-tun/package.nix b/pkgs/by-name/xr/xray-tun/package.nix
new file mode 100644
index 000000000000..264c38d55de4
--- /dev/null
+++ b/pkgs/by-name/xr/xray-tun/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule {
+  pname = "xray-tun";
+  version = "0.0.8-unstable-2025-12-29";
+
+  src = fetchFromGitHub {
+    owner = "goxray";
+    repo = "tun";
+    rev = "0d07c6bbe69cc5c73f6a0e82cdf78be8f85d9738";
+    hash = "sha256-cy/0/OEt4mbMhwpinjFmZfkIMXhWy5JmhNQLvSjULGs=";
+  };
+
+  vendorHash = "sha256-jNGjpXjuaFU/WbedE87sUGo1pq+MLaMIFqeIOp8m1wk=";
+
+  postInstall = ''
+    mv $out/bin/tun $out/bin/xray-tun
+  '';
+
+  meta = {
+    description = "CLI Xray VPN client";
+    homepage = "https://github.com/goxray/tun";
+    license = lib.licenses.mit;
+    mainProgram = "xray-tun";
+    maintainers = with lib.maintainers; [ lalala ];
+  };
+}
