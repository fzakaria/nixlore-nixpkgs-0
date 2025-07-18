From: "Jordan Bravo" <jordan@bravo.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rustdress: init at 0.5.2
Date: Fri, 18 Jul 2025 22:41:30 +0000
Message-ID: <426511.patch.191d8dfc8cc2@nixpkgs.nixlore.dev>
In-Reply-To: <426511@nixpkgs.nixlore.dev>
References: <426511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426511/commits/191d8dfc8cc24e2d72decc909a04451f2ef91e4e
X-GitHub-Login: jordan-bravo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rustdress/package.nix | 38 +++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/ru/rustdress/package.nix

diff --git a/pkgs/by-name/ru/rustdress/package.nix b/pkgs/by-name/ru/rustdress/package.nix
new file mode 100644
index 000000000000..27ac2b33562c
--- /dev/null
+++ b/pkgs/by-name/ru/rustdress/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  cmake,
+  openssl,
+  pkg-config,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "rustdress";
+  version = "0.5.2";
+
+  src = fetchFromGitHub {
+    owner = "niteshbalusu11";
+    repo = "rustdress";
+    tag = "v${version}";
+    hash = "sha256-XEXvAAnktr7gfk3y8kLtrVmg0slx5wc4dCCWT2r+Wj0=";
+  };
+
+  cargoHash = "sha256-COuHTjEy/VkfVd2/kjTKw1kiJI0XC72TEXaS8lVXsAQ=";
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+  buildInputs = [
+    openssl
+  ];
+
+  meta = {
+    description = "Self-hosted Lightning Address Server";
+    homepage = "https://github.com/niteshbalusu11/rustdress";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jordan-bravo ];
+    mainProgram = "rustdress";
+  };
+}
