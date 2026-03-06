From: "bentenjamin" <git@benten.8shield.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaziPackages.faster-piper: Init at 1.0
Date: Fri, 06 Mar 2026 14:47:32 +0000
Message-ID: <497242.patch.ace46eb05d43@nixpkgs.nixlore.dev>
In-Reply-To: <497242@nixpkgs.nixlore.dev>
References: <497242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497242/commits/ace46eb05d434095802a6c06dc96255b68b584b9
X-GitHub-Login: bentenjamin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ya/yazi/plugins/faster-piper/default.nix  | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)
 create mode 100644 pkgs/by-name/ya/yazi/plugins/faster-piper/default.nix

diff --git a/pkgs/by-name/ya/yazi/plugins/faster-piper/default.nix b/pkgs/by-name/ya/yazi/plugins/faster-piper/default.nix
new file mode 100644
index 000000000000..71b1b08e243c
--- /dev/null
+++ b/pkgs/by-name/ya/yazi/plugins/faster-piper/default.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkYaziPlugin,
+}:
+mkYaziPlugin {
+  pname = "faster-piper.yazi";
+  version = "1.0";
+
+  src = fetchFromGitHub {
+    owner = "alberti42";
+    repo = "faster-piper.yazi";
+    rev = "3bb7be5b5327069ee01c8f445e2b93aee6a3c13e";
+    hash = "sha256-Rr1JYSDi4wWQu5DTMu3i2NfrXNG46idXKYJtRTuD38c=";
+  };
+
+  meta = {
+    description = "A fast, cache-aware reimplementation of piper.yazi for Yazi.";
+    homepage = "https://github.com/alberti42/faster-piper.yazi";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ bentenjamin ];
+  };
+}
