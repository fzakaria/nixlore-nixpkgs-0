From: "NeverBehave" <git@never.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shadowsocks-qtun-plugin: init at 0.3.0
Date: Fri, 05 Sep 2025 05:28:14 +0000
Message-ID: <440323.patch.6816db8a69af@nixpkgs.nixlore.dev>
In-Reply-To: <440323@nixpkgs.nixlore.dev>
References: <440323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440323/commits/6816db8a69af5a56dcda0f58414b278c0ccf3633
X-GitHub-Login: NeverBehave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sh/shadowsocks-qtun-plugin/package.nix    | 27 +++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/sh/shadowsocks-qtun-plugin/package.nix

diff --git a/pkgs/by-name/sh/shadowsocks-qtun-plugin/package.nix b/pkgs/by-name/sh/shadowsocks-qtun-plugin/package.nix
new file mode 100644
index 000000000000..347ac5550160
--- /dev/null
+++ b/pkgs/by-name/sh/shadowsocks-qtun-plugin/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "shadowsocks-qtun-plugin";
+  version = "0.3.0-unstable-2026-02-07";
+
+  src = fetchFromGitHub {
+    owner = "shadowsocks";
+    repo = "qtun";
+    rev = "ab58110075488f8411b0eafd3d9412be2ace3c61";
+    hash = "sha256-hA/XoSZcnci2PqfeyR0ELi4dty9jE3Lsq/lgOfZ0zQ0=";
+  };
+
+  cargoHash = "sha256-iIqN25t9GxQ4jC5NtpOuDztdS+mCnEh7oDJXm9PivOo=";
+
+  meta = {
+    description = "Yet another SIP003 plugin based on IETF-QUIC";
+    homepage = "https://github.com/shadowsocks/qtun";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ neverbehave ];
+    mainProgram = "qtun-server";
+  };
+}
