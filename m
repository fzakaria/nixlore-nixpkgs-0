From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nufraw-thumbnailer: migrate to by-name
Date: Tue, 14 Apr 2026 17:04:13 +0000
Message-ID: <510024.patch.7cfa8aa5770b@nixpkgs.nixlore.dev>
In-Reply-To: <510024@nixpkgs.nixlore.dev>
References: <510024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510024/commits/7cfa8aa5770b5a24d7025e59471bde1ca5372287
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nufraw-thumbnailer/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)
 create mode 100644 pkgs/by-name/nu/nufraw-thumbnailer/package.nix

diff --git a/pkgs/by-name/nu/nufraw-thumbnailer/package.nix b/pkgs/by-name/nu/nufraw-thumbnailer/package.nix
new file mode 100644
index 000000000000..0b96053ee0d5
--- /dev/null
+++ b/pkgs/by-name/nu/nufraw-thumbnailer/package.nix
@@ -0,0 +1,11 @@
+{
+  nufraw,
+  ...
+}@args:
+
+nufraw.override (
+  {
+    addThumbnailer = true;
+  }
+  // removeAttrs args [ "nufraw" ]
+)
