From: "nicknb" <nicknb@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clidle: init at 0.1.0
Date: Sun, 12 Oct 2025 21:11:40 +0000
Message-ID: <451465.patch.663f7b99f236@nixpkgs.nixlore.dev>
In-Reply-To: <451465@nixpkgs.nixlore.dev>
References: <451465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451465/commits/663f7b99f236df463c06d27e9cb8382b8ceb04c0
X-GitHub-Login: fk29g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clidle/package.nix | 32 ++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/cl/clidle/package.nix

diff --git a/pkgs/by-name/cl/clidle/package.nix b/pkgs/by-name/cl/clidle/package.nix
new file mode 100644
index 000000000000..25893b676ba4
--- /dev/null
+++ b/pkgs/by-name/cl/clidle/package.nix
@@ -0,0 +1,32 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  lib,
+}:
+
+let
+  name = "clidle";
+  url = "https://github.com/ajeetdsouza/${name}";
+in
+buildGoModule (finalAttrs: {
+  pname = name;
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "ajeetdsouza";
+    repo = name;
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-WplqB0IvVI/Dyg36xsazhYRpkQxxf+nQo1ye+ewuAiI=";
+  };
+  vendorHash = "sha256-vevil9MxPr3YcB7m1Jzvypioq6aOkWrQeFCC1fPeQKw=";
+
+  meta = {
+    changelog = "${url}/releases/tag/v${finalAttrs.version}";
+    homepage = url;
+    description = "Play Wordle in your terminal";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.nicknb ];
+    mainProgram = "clidle";
+    platforms = lib.platforms.unix;
+  };
+})
