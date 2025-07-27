From: "Johannes Arnold" <jarnold@b1-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linkstack: init at 4.8.4
Date: Sun, 27 Jul 2025 17:21:51 +0000
Message-ID: <428890.patch.4aa02d33270c@nixpkgs.nixlore.dev>
In-Reply-To: <428890@nixpkgs.nixlore.dev>
References: <428890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428890/commits/4aa02d33270c5aa1d606ef465a92e3f9f9619c81
X-GitHub-Login: j0hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linkstack/package.nix | 28 +++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/li/linkstack/package.nix

diff --git a/pkgs/by-name/li/linkstack/package.nix b/pkgs/by-name/li/linkstack/package.nix
new file mode 100644
index 000000000000..4769a9554df1
--- /dev/null
+++ b/pkgs/by-name/li/linkstack/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  fetchFromGitHub,
+  php,
+}:
+
+php.buildComposerProject2 (finalAttrs: {
+  pname = "linkstack";
+  version = "4.8.4";
+
+  src = fetchFromGitHub {
+    owner = "LinkStackOrg";
+    repo = "LinkStack";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-k0YvCUawm79Te/Im+mz8VpNUwNjSBblatTJGWsEvLnI=";
+  };
+
+  vendorHash = "sha256-dof4M3Sfnkc1Ms3gZDuqmhWvwzsk7EP9eb0LV7ui+tU=";
+
+  composerStrictValidation = false;
+
+  meta = {
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [ j0hax ];
+    description = "A customizable link sharing platform";
+    homepage = "https://linkstack.org/";
+  };
+})
