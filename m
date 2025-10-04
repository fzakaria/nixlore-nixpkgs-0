From: "Tungsten842" <886724vf@anonaddy.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/fstrim: enable AccuracySec, Persistent and RandomizedDelaySec
Date: Sat, 04 Oct 2025 09:08:52 +0000
Message-ID: <448477.patch.f91d5f607acc@nixpkgs.nixlore.dev>
In-Reply-To: <448477@nixpkgs.nixlore.dev>
References: <448477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448477/commits/f91d5f607acce7487aa32f8470331ec52d617803
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/fstrim.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/misc/fstrim.nix b/nixos/modules/services/misc/fstrim.nix
index 6e115d99dcd9..e8b2abcc6fba 100644
--- a/nixos/modules/services/misc/fstrim.nix
+++ b/nixos/modules/services/misc/fstrim.nix
@@ -42,6 +42,10 @@ in
 
     systemd.timers.fstrim = {
       timerConfig = {
+        # https://github.com/util-linux/util-linux/blob/master/sys-utils/fstrim.timer
+        AccuracySec = lib.mkDefault "1h";
+        Persistent = lib.mkDefault true;
+        RandomizedDelaySec = lib.mkDefault "100min";
         OnCalendar = [
           ""
           cfg.interval
