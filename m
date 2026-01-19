From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] stalwart(-mail): fix rl docs
Date: Mon, 19 Jan 2026 22:15:38 +0000
Message-ID: <481776.patch.189136ac762c@nixpkgs.nixlore.dev>
In-Reply-To: <481776@nixpkgs.nixlore.dev>
References: <481776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481776/commits/189136ac762c6c4fcf37644339354ba704aaa156
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* replace references to `stalwart-mail`

Related to: NixOS/nixpkgs#473375
---
 nixos/doc/manual/release-notes/rl-2411.section.md | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index 28cc21b77b4d..e71ac658b231 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -508,8 +508,8 @@
 
 - Legacy package `stalwart-mail_0_6` was dropped, please note the
   [manual upgrade process](https://github.com/stalwartlabs/mail-server/blob/main/UPGRADING.md)
-  before changing the package to `pkgs.stalwart-mail` in
-  [`services.stalwart-mail.package`](#opt-services.stalwart-mail.package).
+  before changing the package to `pkgs.stalwart` in
+  [`services.stalwart.package`](#opt-services.stalwart.package).
 
 - `nomad_1_5` and `nomad_1_6` were dropped, as [they have reached end-of-life upstream](https://support.hashicorp.com/hc/en-us/articles/360021185113-Support-Period-and-End-of-Life-EOL-Policy). Evaluating them will throw an error.
 
@@ -539,14 +539,14 @@
   for information on working around `output '...' is not allowed to refer to
   the following paths` errors caused by this change.
 
-- `services.stalwart-mail` now runs under the `stalwart-mail` system user
+- `services.stalwart` now runs under the `stalwart` system user
   instead of a dynamic one via `DynamicUser` in order to avoid automatic
   ownership changes on its large file store on service restart.
   This change requires to manually move the state directory from
-  `/var/lib/private/stalwart-mail` to `/var/lib/stalwart-mail`, and to
-  change the ownership of the directory and its content to `stalwart-mail`.
+  `/var/lib/private/stalwart-mail` to `/var/lib/stalwart`, and to
+  change the ownership of the directory and its content to `stalwart`.
 
-- `services.stalwart-mail` now uses RocksDB as the default storage backend
+- `services.stalwart` now uses RocksDB as the default storage backend
   for `stateVersion` ≥ 24.11. It was previously using SQLite for structured
   data and the filesystem for blobs.
 
