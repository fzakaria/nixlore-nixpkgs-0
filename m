From: "Nicholas Malcolm" <bubylou@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] numa: init at 0.20.0
Date: Sun, 17 May 2026 21:18:28 +0000
Message-ID: <521375.patch.1b6536710850@nixpkgs.nixlore.dev>
In-Reply-To: <521375@nixpkgs.nixlore.dev>
References: <521375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521375/commits/1b653671085015b92adad386686d6e0f8192803e
X-GitHub-Login: bubylou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/numa/package.nix | 40 ++++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/nu/numa/package.nix

diff --git a/pkgs/by-name/nu/numa/package.nix b/pkgs/by-name/nu/numa/package.nix
new file mode 100644
index 000000000000..f874e436d51e
--- /dev/null
+++ b/pkgs/by-name/nu/numa/package.nix
@@ -0,0 +1,40 @@
+{
+  rustPlatform,
+  nix-update-script,
+  lib,
+  fetchFromGitHub,
+}:
+let
+  pname = "numa";
+  version = "0.20.0";
+  gitHash = "sha256-RCb3k8uDnF3bUXAoKbEM6xBC7S9sKyDRy+bjhodqPeg=";
+  cargoHash = "sha256-svTcUocOSHNmXcPQaBusOSh3oVb2kRbPS9Hy4XdVpv4=";
+
+  src = fetchFromGitHub {
+    owner = "razvandimescu";
+    repo = pname;
+    tag = "v${version}";
+    hash = gitHash;
+  };
+in
+rustPlatform.buildRustPackage {
+  inherit
+    pname
+    src
+    version
+    cargoHash
+    ;
+
+  __structuredAttrs = true;
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Portable DNS resolver in Rust";
+    homepage = "https://numa.rs";
+    changelog = "https://github.com/razvandimescu/numa/releases/tag/v${version}";
+    license = with lib.licenses; mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ bubylou ];
+    mainProgram = "numa";
+  };
+}
