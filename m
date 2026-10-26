From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] reaction: 2.5.1 -> 2.6.0
Date: Mon, 26 Oct 2026 17:49:35 +0000
Message-ID: <579314.patch.c1f0cdd1d5bf@nixpkgs.nixlore.dev>
In-Reply-To: <579314@nixpkgs.nixlore.dev>
References: <579314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579314/commits/c1f0cdd1d5bff15966baafd90304b95320738315
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

reaction-plugins.reaction-plugin-httpban: init

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
(cherry picked from commit 08d8ddd5b8111214ae39d7eb9cd543c34263ed8b)
---
 pkgs/by-name/re/reaction/package.nix                      | 6 +++---
 .../re/reaction/plugins/reaction-plugin-httpban.nix       | 8 ++++++++
 2 files changed, 11 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/re/reaction/plugins/reaction-plugin-httpban.nix

diff --git a/pkgs/by-name/re/reaction/package.nix b/pkgs/by-name/re/reaction/package.nix
index 2ac26aeb3a47..cd07c205f522 100644
--- a/pkgs/by-name/re/reaction/package.nix
+++ b/pkgs/by-name/re/reaction/package.nix
@@ -13,17 +13,17 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "reaction";
-  version = "2.5.1";
+  version = "2.6.0";
 
   src = fetchFromGitLab {
     domain = "framagit.org";
     owner = "ppom";
     repo = "reaction";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-a1ioQ+1CvC22tUeyVG8A7hciP+bXvX/UcRi0++To5Ik=";
+    hash = "sha256-8AAebeVbonWipmdwwdHp5W+uDBa9ueMZ50eYWfqGKV0=";
   };
 
-  cargoHash = "sha256-qbhNswQW6ExkMQ+KiAr50EOLiDScwm9hILiiN9GxGWU=";
+  cargoHash = "sha256-SOMYAdaMY3GGJotZRRY62rV9L0p86OJodC291oc76YQ=";
 
   nativeBuildInputs = [ installShellFiles ];
 
diff --git a/pkgs/by-name/re/reaction/plugins/reaction-plugin-httpban.nix b/pkgs/by-name/re/reaction/plugins/reaction-plugin-httpban.nix
new file mode 100644
index 000000000000..eecd54876b96
--- /dev/null
+++ b/pkgs/by-name/re/reaction/plugins/reaction-plugin-httpban.nix
@@ -0,0 +1,8 @@
+{
+  reaction,
+  cmake,
+  ...
+}:
+reaction.mkReactionPlugin "reaction-plugin-httpban" {
+  nativeBuildInputs = [ cmake ];
+}
