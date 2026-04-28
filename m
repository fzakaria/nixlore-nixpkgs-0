From: "nemeott" <123220311+nemeott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaziPlugins.office: init at 0-unstable-2026-04-22
Date: Tue, 28 Apr 2026 03:07:09 +0000
Message-ID: <514300.patch.c8c01bdca36c@nixpkgs.nixlore.dev>
In-Reply-To: <514300@nixpkgs.nixlore.dev>
References: <514300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514300/commits/c8c01bdca36cbf490174e9a934d3e91f2f75587f
X-GitHub-Login: nemeott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ya/yazi/plugins/office/default.nix        | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)
 create mode 100644 pkgs/by-name/ya/yazi/plugins/office/default.nix

diff --git a/pkgs/by-name/ya/yazi/plugins/office/default.nix b/pkgs/by-name/ya/yazi/plugins/office/default.nix
new file mode 100644
index 000000000000..08d6f42d187d
--- /dev/null
+++ b/pkgs/by-name/ya/yazi/plugins/office/default.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkYaziPlugin,
+}:
+mkYaziPlugin {
+  pname = "office.yazi";
+  version = "0-unstable-2026-04-22";
+
+  src = fetchFromGitHub {
+    owner = "macydnah";
+    repo = "office.yazi";
+    rev = "41ebef8be9dded98b5179e8af65be71b30a1ac4d";
+    hash = "sha256-QFto48D+Z8qHl7LHoDDprvr5mIJY8E7j37cUpRjKdNk=";
+  };
+
+  meta = {
+    description = "A plugin to preview office documents in Yazi";
+    homepage = "https://github.com/macydnah/office.yazi";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ nemeott ];
+  };
+}
