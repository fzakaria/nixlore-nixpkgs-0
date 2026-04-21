From: "Jon Hermansen" <jon.hermansen@obsidian.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tansu: init at 0.6.0
Date: Tue, 21 Apr 2026 14:57:11 +0000
Message-ID: <512110.patch.3a294c8f4c6e@nixpkgs.nixlore.dev>
In-Reply-To: <512110@nixpkgs.nixlore.dev>
References: <512110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512110/commits/3a294c8f4c6e3b59e755d723fd424563c98e3671
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tansu/package.nix | 46 +++++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/ta/tansu/package.nix

diff --git a/pkgs/by-name/ta/tansu/package.nix b/pkgs/by-name/ta/tansu/package.nix
new file mode 100644
index 000000000000..5a5449eb0fb0
--- /dev/null
+++ b/pkgs/by-name/ta/tansu/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+  # tansu-client's tests::tcp_client_server binds 127.0.0.1; darwin sandbox blocks it without this.
+  __darwinAllowLocalNetworking = true;
+
+  pname = "tansu";
+  version = "0.6.0";
+
+  src = fetchFromGitHub {
+    owner = "tansu-io";
+    repo = "tansu";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-8mk3PQInvnqLQaChiBFDXjEqu5vWT/RbApQr71/zqFs=";
+  };
+
+  cargoHash = "sha256-E1eR9U3Qa4pBtiovflqgMWBoWUP8mCxqT7Fb99yBqvI=";
+
+  buildFeatures = [
+    "dynostore"
+    "libsql"
+    "slatedb"
+    "turso"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Drop-in replacement for Apache Kafka";
+    homepage = "https://tansu.io";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ jonhermansen ];
+    mainProgram = "tansu";
+    platforms = lib.platforms.unix;
+  };
+})
