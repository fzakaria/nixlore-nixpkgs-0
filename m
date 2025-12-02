From: "Matthew_Cash" <matthew@matthew-cash.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/hyperv: only bring online memory/cpu that is currently offline
Date: Tue, 02 Dec 2025 20:30:23 +0000
Message-ID: <467257.patch.c00ccc84e70a@nixpkgs.nixlore.dev>
In-Reply-To: <467257@nixpkgs.nixlore.dev>
References: <467257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467257/commits/c00ccc84e70ada86b1b053449b810581d34f4e28
X-GitHub-Login: MatthewCash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes a warning in udev-worker from trying to set already-online hardware to online
---
 nixos/modules/virtualisation/hyperv-guest.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/virtualisation/hyperv-guest.nix b/nixos/modules/virtualisation/hyperv-guest.nix
index 9161cacdd400..80634c6d72d5 100644
--- a/nixos/modules/virtualisation/hyperv-guest.nix
+++ b/nixos/modules/virtualisation/hyperv-guest.nix
@@ -52,10 +52,10 @@ in
         destination = "/etc/udev/rules.d/99-hyperv-cpu-and-memory-hotadd.rules";
         text = ''
           # Memory hotadd
-          SUBSYSTEM=="memory", ACTION=="add", DEVPATH=="/devices/system/memory/memory[0-9]*", TEST=="state", ATTR{state}="online"
+          SUBSYSTEM=="memory", ACTION=="add", DEVPATH=="/devices/system/memory/memory[0-9]*", TEST=="state", ATTR{state}=="offline", ATTR{state}="online"
 
           # CPU hotadd
-          SUBSYSTEM=="cpu", ACTION=="add", DEVPATH=="/devices/system/cpu/cpu[0-9]*", TEST=="online", ATTR{online}="1"
+          SUBSYSTEM=="cpu", ACTION=="add", DEVPATH=="/devices/system/cpu/cpu[0-9]*", TEST=="online", ATTR{online}=="0", ATTR{online}="1"
         '';
       }
     );
