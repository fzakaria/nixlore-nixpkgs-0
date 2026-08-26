From: "David Wolff" <nixpkgs@dav.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nushellPlugins.port_extension: init at 0.116.0
Date: Wed, 26 Aug 2026 00:24:42 +0000
Message-ID: <556575.patch.1eed4db5b9c2@nixpkgs.nixlore.dev>
In-Reply-To: <556575@nixpkgs.nixlore.dev>
References: <556575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556575/commits/1eed4db5b9c2bc8dccea82de443e4a7f2ab6a105
X-GitHub-Login: dav-wolff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nushell/plugins/default.nix   |  1 +
 .../plugins/port_extension/package.nix        | 30 +++++++++++++++++++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/nu/nushell/plugins/port_extension/package.nix

diff --git a/pkgs/by-name/nu/nushell/plugins/default.nix b/pkgs/by-name/nu/nushell/plugins/default.nix
index 6ae93796e060..72fd5236d83c 100644
--- a/pkgs/by-name/nu/nushell/plugins/default.nix
+++ b/pkgs/by-name/nu/nushell/plugins/default.nix
@@ -14,6 +14,7 @@
   highlight = callPackage ./highlight/package.nix { };
   net = callPackage ./net/package.nix { };
   polars = callPackage ./polars/package.nix { };
+  port_extension = callPackage ./port_extension/package.nix { };
   query = callPackage ./query/package.nix { };
   skim = callPackage ./skim/package.nix { };
   units = callPackage ./units/package.nix { };
diff --git a/pkgs/by-name/nu/nushell/plugins/port_extension/package.nix b/pkgs/by-name/nu/nushell/plugins/port_extension/package.nix
new file mode 100644
index 000000000000..a41febed1b44
--- /dev/null
+++ b/pkgs/by-name/nu/nushell/plugins/port_extension/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "nu_plugin_port_extension";
+  version = "0.116.0";
+
+  src = fetchFromGitHub {
+    owner = "fmotalleb";
+    repo = "nu_plugin_port_extension";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-MIFfkhzvKkMiX1OecJozGkk9oBWchMyE8bmuUhEnIMk=";
+  };
+
+  cargoHash = "sha256-BTmH0SZNXDhgAnfnIDLW5DjE9mq9OjU7eCaTUSQH2dI=";
+
+  passthru.update-script = nix-update-script { };
+
+  meta = {
+    description = "Nushell plugin for listing active connections and scanning ports on a target address";
+    mainProgram = "nu_plugin_port_extension";
+    homepage = "https://github.com/fmotalleb/nu_plugin_port_extension";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dav-wolff ];
+  };
+})
