From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] netvisor: init at 0.11.1
Date: Sun, 09 Nov 2025 12:38:22 +0000
Message-ID: <460039.patch.85a7dd0843f5@nixpkgs.nixlore.dev>
In-Reply-To: <460039@nixpkgs.nixlore.dev>
References: <460039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460039/commits/85a7dd0843f51a44403396d7122bf5a6eac1870e
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netvisor/package.nix | 79 ++++++++++++++++++++++++++++
 1 file changed, 79 insertions(+)
 create mode 100644 pkgs/by-name/ne/netvisor/package.nix

diff --git a/pkgs/by-name/ne/netvisor/package.nix b/pkgs/by-name/ne/netvisor/package.nix
new file mode 100644
index 000000000000..346ec19c5710
--- /dev/null
+++ b/pkgs/by-name/ne/netvisor/package.nix
@@ -0,0 +1,79 @@
+{
+  buildNpmPackage,
+  fetchFromGitHub,
+  lib,
+  rustPlatform,
+
+  public_server_protocol ? null,
+  public_server_hostname ? null,
+  public_server_port ? null,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "netvisor";
+  version = "0.11.1";
+
+  src = fetchFromGitHub {
+    owner = "mayanayza";
+    repo = "netvisor";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-U4Iqv6HzXO417aPadMkDiO+wcdDYvL8rzIVm/axNW4o=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/backend";
+
+  cargoHash = "sha256-r21r/C5o4gDPfZaM/sa8tsixMQFoo9toVh1suWtXIJE=";
+
+  ui = buildNpmPackage {
+    inherit (finalAttrs) src;
+    name = "${finalAttrs.pname}-ui";
+
+    postPatch = ''
+      cd ui
+    '';
+
+    npmDepsHash = "sha256-PPfLW6kYa82v+lk1BOot2LdYypsJLAXv+N6xcqarr74=";
+
+    env =
+      lib.optionalAttrs (public_server_hostname != null) {
+        PUBLIC_SERVER_HOSTNAME = public_server_hostname;
+      }
+      // lib.optionalAttrs (public_server_protocol != null) {
+        PUBLIC_SERVER_PROTOCOL = toString public_server_protocol;
+      }
+      // lib.optionalAttrs (public_server_port != null) {
+        PUBLIC_SERVER_PORT = toString public_server_port;
+      };
+
+    postBuild = ''
+      mkdir -p $out/html
+      cp -r build/* $out/html
+    '';
+  };
+
+  checkFlags = [
+    # Requires `/var/run/docker.sock`
+    "--skip test_all_tables_have_entity_mapping"
+    "--skip test_database_schema_backward_compatibility"
+    "--skip test_host_consolidation"
+    "--skip test_host_deduplication_on_create"
+    "--skip test_host_upsert_merges_new_data"
+    "--skip test_service_deduplication_on_create"
+    "--skip test_service_deletion_cleans_up_relationships"
+    "--skip test_struct_deserialization_backward_compatibility"
+
+    # Requires internet
+    "--skip test_service_definition_logo_urls_resolve"
+    "--skip test_service_patterns_are_specific_enough"
+
+    "--skip test_full_integration"
+  ];
+
+  meta = {
+    description = "Automatically discover and visually document network infrastructure";
+    homepage = "https://github.com/mayanayza/netvisory";
+    changelog = "https://github.com/mayanayza/netvisor/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.agpl3Only;
+    maintainers = [ lib.maintainers.rhoriguchi ];
+  };
+})
