From: "kpbaks" <kristoffer.pbs@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] yaziPlugins.kdeconnect-send: init at 0-unstable-2026-05-12
Date: Sun, 31 May 2026 19:17:32 +0000
Message-ID: <526464.patch.3f7764964ed9@nixpkgs.nixlore.dev>
In-Reply-To: <526464@nixpkgs.nixlore.dev>
References: <526464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526464/commits/3f7764964ed996355dcbcd37cb87a8afdb732914
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../yazi/plugins/kdeconnect-send/default.nix  | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)
 create mode 100644 pkgs/by-name/ya/yazi/plugins/kdeconnect-send/default.nix

diff --git a/pkgs/by-name/ya/yazi/plugins/kdeconnect-send/default.nix b/pkgs/by-name/ya/yazi/plugins/kdeconnect-send/default.nix
new file mode 100644
index 000000000000..752bc1b7b36d
--- /dev/null
+++ b/pkgs/by-name/ya/yazi/plugins/kdeconnect-send/default.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkYaziPlugin,
+}:
+mkYaziPlugin {
+  pname = "kdeconnect-send.yazi";
+  version = "0-unstable-2026-05-12";
+
+  src = fetchFromGitHub {
+    owner = "Deepak22903";
+    repo = "kdeconnect-send.yazi";
+    rev = "06674d12779bd7243793bb29cf0a5f1273467d3d";
+    hash = "sha256-pfvmjQw8m/0yUdCK+TW0mvZDWAfyx1skmPjvWSTvk00=";
+  };
+
+  meta = {
+    description = "Send selected files to your smartphone or other devices using KDE Connect";
+    homepage = "https://github.com/Deepak22903/kdeconnect-send.yazi";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kpbaks ];
+  };
+}
