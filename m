From: "azban" <me@azban.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rofi-firefox-bookmarks: init at 0.1.0 A rofi script for searching and opening Firefox bookmarks
Date: Fri, 13 Mar 2026 07:21:54 +0000
Message-ID: <499489.patch.186a68d9d88f@nixpkgs.nixlore.dev>
In-Reply-To: <499489@nixpkgs.nixlore.dev>
References: <499489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499489/commits/186a68d9d88f7ddc152e8bc54166d03e5a5e9cec
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ro/rofi-firefox-bookmarks/package.nix     | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/ro/rofi-firefox-bookmarks/package.nix

diff --git a/pkgs/by-name/ro/rofi-firefox-bookmarks/package.nix b/pkgs/by-name/ro/rofi-firefox-bookmarks/package.nix
new file mode 100644
index 000000000000..88111acdf174
--- /dev/null
+++ b/pkgs/by-name/ro/rofi-firefox-bookmarks/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "rofi-firefox-bookmarks";
+  version = "0.1.0";
+  pyproject = true;
+  build-system = [
+    python3Packages.setuptools
+  ];
+
+  src = fetchFromGitHub {
+    owner = "azban";
+    repo = "rofi-firefox-bookmarks";
+    tag = "v${version}";
+    hash = "sha256-tGuBNxGri1jUYgNRaOqvF7x0PuEmiDH5zjn0o73eJ/E=";
+  };
+
+  installFlags = [ "PREFIX=$(out)" ];
+
+  meta = {
+    homepage = "https://github.com/azban/rofi-firefox-bookmarks";
+    description = "Rofi script to search and open Firefox bookmarks";
+    maintainers = with lib.maintainers; [ azban ];
+    license = lib.licenses.mit;
+    mainProgram = "rofi-firefox-bookmarks";
+  };
+}
