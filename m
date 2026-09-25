From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] nixos/doc/rl-2611: document Podman 6 upgrade
Date: Fri, 25 Sep 2026 16:09:58 +0000
Message-ID: <566901.patch.e6dfba8a8c8e@nixpkgs.nixlore.dev>
In-Reply-To: <566901@nixpkgs.nixlore.dev>
References: <566901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566901/commits/e6dfba8a8c8e5467efc80b77fde17f3e4142ef0a
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index ba0ca252488e..02be43451402 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -229,6 +229,30 @@
   Deployments running the server and worker in the same network namespace must also set at least the worker
   `AUTHENTIK_LISTEN__HTTP` address so that the server and worker do not bind to the same address.
 
+- `podman` has been updated to Podman 6.
+  - BoltDB support was dropped. Podman has been automatically migrating to SQLite since 5.8.0 on system reboots.
+  - `iptables` support was dropped, Podman now unconditionally uses its `nftables` backend.
+    This has the side effect that DNS in custom networks no longer works for rootful containers without a corresponding firewall rule when using the `iptables` or `nftables` firewall backend.
+    The `firewalld` backend is not affected.
+    `virtualisation.podman.dns` has been introduced to allow DNS traffic configuration.
+    Network interfaces whose name starts with `podman` are allowed by default.
+    If you have custom podman networks with non-default interface names, add them to `virtualisation.podman.dns.interfaces`.
+
+  - `netavark` is now the only supported networking backend.
+  - `slirp4netns` is no longer supported for rootless networking, `pasta` is now the default and only available option.
+    Existing containers using `slirp4netns` must be migrated using `podman system migrate`.
+  - Configuration was rewritten and now follows the [UAPI.6 Configuration Files Specification](https://uapi-group.org/specifications/specs/configuration_files_specification/).
+
+    See https://github.com/podman-container-tools/podman/blob/v6.0.0/contrib/design-docs/config-file-parsing.md.
+
+    Configuration files are now split into common, rootful and rootless versions.
+    `virtualisation.containers` was updated to support the new configuration format.
+
+    Configurations which set `graphroot` or `runroot` must move these from the common configuration to the rootful config
+    because rootless podman reads this configuration now as well.
+  - Upgrading with `nixos-rebuild boot` and rebooting is recommended, to complete the BoltDB migration and drop stale iptables rules.
+  - See upstream release notes: https://github.com/podman-container-tools/podman/blob/v6.1.2/RELEASE_NOTES.md#600
+
 - `qt.platformTheme` no longer supports the `gtk2` option as GTK 2 had reached end-of-life and will be removed in Nixpkgs.
 
 - `services.paperless` has been updated to paperless-ngx 3.0, a major release; review the [upstream v3 migration guide](https://docs.paperless-ngx.com/migration-v3/) before upgrading.
