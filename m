From: "Nick Blumenauer" <nicknb@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] enola: init at 0.4.0
Date: Sat, 10 Jan 2026 15:17:48 +0000
Message-ID: <478750.patch.9c1f373c8d66@nixpkgs.nixlore.dev>
In-Reply-To: <478750@nixpkgs.nixlore.dev>
References: <478750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478750/commits/9c1f373c8d66c2709d9425f439407a7844a79c52
X-GitHub-Login: fk29g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/enola/package.nix | 31 +++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/en/enola/package.nix

diff --git a/pkgs/by-name/en/enola/package.nix b/pkgs/by-name/en/enola/package.nix
new file mode 100644
index 000000000000..ddc519be3037
--- /dev/null
+++ b/pkgs/by-name/en/enola/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "enola";
+  version = "0.4.0";
+
+  src = fetchFromGitHub {
+    owner = "TheYahya";
+    repo = "enola";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-vXc/Ak4IUIzZwH67jEZrsrWk9DPbJvGuXpqIdauIOZ0=";
+  };
+
+  vendorHash = "sha256-8xwvnwpK/jExB3U7EA3Xa5kpUbqN27qvUrIwCAwWbE4=";
+
+  meta = {
+    description = "CLI to find social media accounts by username, similar to Sherlock";
+    homepage = "https://github.com/TheYahya/enola";
+    changelog = "https://github.com/TheYahya/enola/releases/tag/v${finalAttrs.version}";
+    mainProgram = "enola";
+    maintainers = with lib.maintainers; [
+      nicknb
+    ];
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+  };
+})
