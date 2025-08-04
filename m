From: "Aaron Honeycutt" <aaronhoneycutt@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] honeyfetch: init at 1.5.0
Date: Mon, 04 Aug 2025 13:18:29 +0000
Message-ID: <430924.patch.3b24ca134a58@nixpkgs.nixlore.dev>
In-Reply-To: <430924@nixpkgs.nixlore.dev>
References: <430924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430924/commits/3b24ca134a58aeb1d483b58d7adee7482bc77cfe
X-GitHub-Login: ahoneybun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/honeyfetch/package.nix | 29 ++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/ho/honeyfetch/package.nix

diff --git a/pkgs/by-name/ho/honeyfetch/package.nix b/pkgs/by-name/ho/honeyfetch/package.nix
new file mode 100644
index 000000000000..bf11007bcf79
--- /dev/null
+++ b/pkgs/by-name/ho/honeyfetch/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  libdrm,
+  fetchFromGitLab,
+  rustPlatform,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "honeyfetch";
+  version = "1.5.0";
+
+  src = fetchFromGitLab {
+    owner = "ahoneybun";
+    repo = "honeyfetch";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-lFp7L3tcqZ1jAL7V7tfUJDPKO2WCvMekUx+p12fNlcM=";
+  };
+
+  cargoHash = "sha256-u+OF4ali7GoHktY8jihgqUQ+4kFuKQNbiaRUdOJrQfA=";
+
+  buildInputs = [ libdrm ];
+
+  meta = {
+    description = "Classy neofetch but in Rust";
+    homepage = "https://gitlab.com/ahoneybun/honeyfetch";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [ ahoneybun ];
+    platforms = lib.platforms.linux;
+  };
+})
