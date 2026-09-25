From: "wolf4am" <kamiltox2006@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] release-notes-assistant: init at 1.7.3
Date: Fri, 25 Sep 2026 07:22:25 +0000
Message-ID: <566741.patch.7c9c31206610@nixpkgs.nixlore.dev>
In-Reply-To: <566741@nixpkgs.nixlore.dev>
References: <566741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566741/commits/7c9c31206610c0e68d62f5ff612218de48b99697
X-GitHub-Login: wolfram444
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../re/release-notes-assistant/package.nix    | 36 +++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/re/release-notes-assistant/package.nix

diff --git a/pkgs/by-name/re/release-notes-assistant/package.nix b/pkgs/by-name/re/release-notes-assistant/package.nix
new file mode 100644
index 000000000000..0188548f48a3
--- /dev/null
+++ b/pkgs/by-name/re/release-notes-assistant/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitea,
+}:
+buildGoModule (finalAttrs: {
+  pname = "release-notes-assistant";
+  version = "1.7.3";
+
+  src = fetchFromGitea {
+    owner = "forgejo";
+    repo = "release-notes-assistant";
+    rev = "v${finalAttrs.version}";
+    domain = "code.forgejo.org";
+    hash = "sha256-EN4FD2mFaN4jN34e6RfPovYeMnY3/Yd8JWSFVw/f+7Y=";
+  };
+
+  doCheck = false;
+
+  __structuredAttrs = true;
+
+  vendorHash = "sha256-93kN2QP/6Z8J6Z7O+BjhocEcT4A7IqDAfzbl9OxAHFM=";
+
+  meta = {
+    description = "Create or update release notes based on the repository and the pull requests";
+    platforms = lib.platforms.linux;
+    mainProgram = "release-notes-assistant";
+    homepage = "https://code.forgejo.org/forgejo/release-notes-assistant";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [
+      orzklv
+      bahrom04
+      wolfram444
+    ];
+  };
+})
