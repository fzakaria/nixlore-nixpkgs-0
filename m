From: "stinmark" <austinemark254@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linktui: init at 2.0.0
Date: Sat, 05 Dec 2026 13:45:11 +0000
Message-ID: <597935.patch.3b3a5c5b3cbe@nixpkgs.nixlore.dev>
In-Reply-To: <597935@nixpkgs.nixlore.dev>
References: <597935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597935/commits/3b3a5c5b3cbeec2b4b73d0c310b8b3efd348abff
X-GitHub-Login: stinmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix     |  5 +++++
 pkgs/by-name/li/linktui/package.nix | 30 +++++++++++++++++++++++++++++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/li/linktui/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 08ab82e12bda..5ad3dec98c3f 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -28863,6 +28863,11 @@
     keys = [ { fingerprint = "4E2D9B26940E0DABF376B7AF76762421D45837DE"; } ];
     matrix = "@qe7ftcyrpg:matrix.org";
   };
+  stinmark = {
+    github = "stinmark";
+    githubId = 167645394;
+    name = "Austine Mark";
+  };
   stites = {
     email = "sam@stites.io";
     github = "stites";
diff --git a/pkgs/by-name/li/linktui/package.nix b/pkgs/by-name/li/linktui/package.nix
new file mode 100644
index 000000000000..68bc284d1973
--- /dev/null
+++ b/pkgs/by-name/li/linktui/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "linktui";
+  version = "2.0.0";
+
+  src = fetchFromGitHub {
+    owner = "stinmark";
+    repo = "linktui";
+    tag = "v2";
+    hash = "sha256-uLZWuMT8RvXxu7lAVRYZYexRI5mRRzAlB7fPmOaWzYg=";
+  };
+
+  vendorHash = "sha256-pwDTclvZJ0K5EcK/jhYsuMIktgwSn9WHHOl/ptDVPUc=";
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "TUI based Wi-Fi, Bluetooth and VPN manager for Linux";
+    homepage = "https://github.com/stinmark/linktui";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ stinmark ];
+    mainProgram = "linktui";
+    platforms = lib.platforms.linux;
+  };
+})
