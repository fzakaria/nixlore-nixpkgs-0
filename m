From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/release-notes: note shellhub-agent 0.32.0 behavior changes
Date: Wed, 02 Dec 2026 00:38:49 +0000
Message-ID: <596358.patch.2005f60de65b@nixpkgs.nixlore.dev>
In-Reply-To: <596358@nixpkgs.nixlore.dev>
References: <596358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596358/commits/2005f60de65ba62398b1b41bb1a687fe13433c49
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

shellhub-agent 0.31.0 refuses a plain HTTP server address on a host
that is not loopback, and it needs an opt-in for SFTP on restricted
shells. Tell users which environment variables keep the old behavior.

On release-26.11, add the entry to the 26.11 release notes instead of
the 27.05 release notes.

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit eeea8d3e9cf863ce89b4792bb98d5780282f0203)
---
 nixos/doc/manual/release-notes/rl-2611.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 38d756c20f7d..b4665202b8c0 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -636,6 +636,8 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- `shellhub-agent` was updated to 0.32.0. The agent now refuses a plain `http://` value for [](#opt-services.shellhub-agent.server) on a host that is not loopback. To keep a plain HTTP server, set `systemd.services.shellhub-agent.environment.SHELLHUB_ALLOW_INSECURE_SERVER = "true"`. SFTP for accounts with a restricted shell (for example `nologin` or `git-shell`) now needs `SHELLHUB_SFTP_ALLOW_RESTRICTED_SHELLS = "true"` in the same place.
+
 - [services.immich-public-proxy](#opt-services.immich-public-proxy.enable) can now run the optional upload service, which lets visitors of a shared link send photos and videos into it, with [services.immich-public-proxy.upload.enable](#opt-services.immich-public-proxy.upload.enable).
 
 - `services.k3s` and `services.rke2` now expose the images declared in `images` through a `/nix/store` directory symlinked into `/var/lib/rancher/${name}/agent/images/nixos/`. The directory's store path changes whenever any image derivation changes, which makes k3s/rke2 detect and re-import the new archives, while `/var/lib/rancher/${name}/agent/images/` itself remains a normal directory that can still be used for manually added images. Previously, each image was linked with a fixed file name directly in that directory, so the cluster would not notice image updates and old symlinks could become dangling. After upgrading, you may want to remove those dangling symlinks (that was the case already when you wanted to stop deploying an image).
