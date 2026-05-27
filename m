From: "Dennis Schridde" <heri@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nushell-plugin-dns: init at 4.0.14
Date: Wed, 27 May 2026 20:12:07 +0000
Message-ID: <524991.patch.31f8e568ec77@nixpkgs.nixlore.dev>
In-Reply-To: <524991@nixpkgs.nixlore.dev>
References: <524991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524991/commits/31f8e568ec777744cd7990ea98746d7c51930da7
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nushell/plugins/default.nix   |  1 +
 .../nu/nushell/plugins/dns/package.nix        | 40 +++++++++++++++++++
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/nu/nushell/plugins/dns/package.nix

diff --git a/pkgs/by-name/nu/nushell/plugins/default.nix b/pkgs/by-name/nu/nushell/plugins/default.nix
index 6ae93796e060..c55eed91af1d 100644
--- a/pkgs/by-name/nu/nushell/plugins/default.nix
+++ b/pkgs/by-name/nu/nushell/plugins/default.nix
@@ -8,6 +8,7 @@
   bson = callPackage ./bson/package.nix { };
   dbus = callPackage ./dbus/package.nix { inherit dbus; };
   desktop_notifications = callPackage ./desktop_notifications/package.nix { };
+  dns = callPackage ./dns/package.nix { };
   formats = callPackage ./formats/package.nix { };
   gstat = callPackage ./gstat/package.nix { };
   hcl = callPackage ./hcl/package.nix { };
diff --git a/pkgs/by-name/nu/nushell/plugins/dns/package.nix b/pkgs/by-name/nu/nushell/plugins/dns/package.nix
new file mode 100644
index 000000000000..9b8529937ea5
--- /dev/null
+++ b/pkgs/by-name/nu/nushell/plugins/dns/package.nix
@@ -0,0 +1,40 @@
+{
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+  pkg-config,
+  rustPlatform,
+  stdenv,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "nu_plugin_dns";
+  version = "4.0.14";
+
+  src = fetchFromGitHub {
+    owner = "dead10ck";
+    repo = "nu_plugin_dns";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-YXLMNREWuVg838HSbqOVildYCDgroHo3of1fDSZcQjs=";
+  };
+
+  cargoHash = "sha256-xxjh3wRMJQaFS12d4btisMNRem2bQlO51XEPNQ6d0d0=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ]
+  ++ lib.optionals stdenv.cc.isClang [ rustPlatform.bindgenHook ];
+
+  # All tests fail with `Error: Io(IoError { kind: DirectoryNotFound, span: Span[60..61], path: Some("."), additional_context: None, location: None })`,
+  # probably because of https://github.com/dead10ck/nu_plugin_dns/blob/d4cd3deae47336643dc4f3e7608a8275c6acc984/tests/integration.rs#L173-L179:
+  doCheck = false;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Nushell plugin to query DNS";
+    mainProgram = "nu_plugin_dns";
+    homepage = "https://github.com/dead10ck/nu_plugin_dns";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ devurandom ];
+  };
+})
