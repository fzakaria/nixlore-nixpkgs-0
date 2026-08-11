From: "TornaxO7" <tornax@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaziPlugins.yamb: init at 0-unstable-2026-08-11
Date: Tue, 11 Aug 2026 14:28:48 +0000
Message-ID: <551513.patch.236d2839b56d@nixpkgs.nixlore.dev>
In-Reply-To: <551513@nixpkgs.nixlore.dev>
References: <551513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551513/commits/236d2839b56de51674a416cce75f742708105f4e
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yazi/plugins/yamb/default.nix | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)
 create mode 100644 pkgs/by-name/ya/yazi/plugins/yamb/default.nix

diff --git a/pkgs/by-name/ya/yazi/plugins/yamb/default.nix b/pkgs/by-name/ya/yazi/plugins/yamb/default.nix
new file mode 100644
index 000000000000..6ee855836286
--- /dev/null
+++ b/pkgs/by-name/ya/yazi/plugins/yamb/default.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkYaziPlugin,
+}:
+mkYaziPlugin {
+  pname = "yamb.yazi";
+  version = "0-unstable-2026-08-11";
+
+  src = fetchFromGitHub {
+    owner = "h-hg";
+    repo = "yamb.yazi";
+    rev = "971b85862a1a2c5b8133da88b0dd4569adff296e";
+    hash = "sha256-pbwKj4NuIiBMyuRVtbOYWBREZbyg1mKLoCWIAkxrygc=";
+  };
+
+  meta = {
+    description = "Yet another bookmarks plugins. It supports persistence, jumping by a key, jumping by fzf.";
+    homepage = "https://github.com/h-hg/yamb.yazi";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ tornax ];
+  };
+}
