From: "Elec3137" <elec3137@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nftables: enable by default
Date: Mon, 05 Jan 2026 06:01:39 +0000
Message-ID: <477049.patch.78b4f935c9ed@nixpkgs.nixlore.dev>
In-Reply-To: <477049@nixpkgs.nixlore.dev>
References: <477049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477049/commits/78b4f935c9ed667999769ed1958da8d1a4ada1a9
X-GitHub-Login: Elec3137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2705.section.md | 2 ++
 nixos/modules/services/networking/nftables.nix    | 2 +-
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 95714e0c6f0a..3d53ec9c82ba 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -22,6 +22,8 @@
 
 - `runc` was removed from the default runtime list of `podman`. To keep the previous behavior, set `virtualisation.podman.extraRuntimes = [ pkgs.runc ]`.
 
+- `networking.nftables` is now enabled by default.
+
 - [](#opt-services.mealie.settings) has a proper type now:
   - Booleans are coerced to `"true"` and `"false"` instead of `"1"` and `""`.
   - Values other than booleans, ints, strings, paths or packages will be rejected.
diff --git a/nixos/modules/services/networking/nftables.nix b/nixos/modules/services/networking/nftables.nix
index 6f8cef316360..fe72820bd011 100644
--- a/nixos/modules/services/networking/nftables.nix
+++ b/nixos/modules/services/networking/nftables.nix
@@ -51,7 +51,7 @@ in
   options = {
     networking.nftables.enable = lib.mkOption {
       type = lib.types.bool;
-      default = false;
+      default = true;
       description = ''
         Whether to enable nftables and use nftables based firewall if enabled.
         nftables is a Linux-based packet filtering framework intended to
