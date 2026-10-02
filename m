From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] nixos/doc: add release note for contracts
Date: Fri, 02 Oct 2026 15:53:48 +0000
Message-ID: <569488.patch.df13cad167cc@nixpkgs.nixlore.dev>
In-Reply-To: <569488@nixpkgs.nixlore.dev>
References: <569488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569488/commits/df13cad167cc80a5087cde1f3d1c0bf7f8e70ef2
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2611.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 87bc0bfc81bb..5693e6ed264a 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -579,6 +579,8 @@
 
 - `services.cassandra` now runs with `PrivateTmp`. Cassandra keeps no durable or high-traffic data in `/tmp`, so this change only improves the security posture, but at the cost of ease of access to some diagnostic files. The private `/tmp` is a directory on the same file system as before, and systemd removes it when the service stops. See [](#module-services-cassandra-diagnostics) for the files that this affects, and for the commands that now need to run in the mount namespace of the service.
 
+- A contracts mechanism is added, implementing [RFC189](https://github.com/NixOS/rfcs/pull/189). With a contract, a module can request a resource, for example a secret file, without a dependency on one specific provider. More info at [](#contracts). The first contract type is `lib.contracts.fileSecrets`, with a provider `testing.hardcoded-secret`. `services.stash` has the new options `passwordSecret`, `jwtSecretKeySecret` and `sessionStoreKeySecret`, which take the `fileSecrets` contract.
+
 - `programs.regreet` has been renamed to `services.displayManager.regreet`.
 
 - [`programs.hyprland`](#opt-programs.hyprland.enable) no longer installs a `cap_sys_nice` security wrapper for `Hyprland`. Since 0.57.0, Hyprland requests realtime scheduling from rtkit instead, so the module now enables [`security.rtkit`](#opt-security.rtkit.enable) by default.
