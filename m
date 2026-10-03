From: "Kamil Monicz" <kamil@monicz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] discord: add pciutils to the runtime libraries
Date: Sat, 03 Oct 2026 11:42:32 +0000
Message-ID: <569766.patch.a0d01c75b142@nixpkgs.nixlore.dev>
In-Reply-To: <569766@nixpkgs.nixlore.dev>
References: <569766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569766/commits/a0d01c75b142db2dc5e6a61c0dea00ba8e0c3bf0
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Discord's embedded Chromium loads libpci.so.3 to enumerate PCI devices
for GPU identification. Neither the FHS environment nor the non-FHS
runtime path provides it.

Add pciutils to their shared dependency list, covering Discord, PTB and
Canary without duplicating the dependency in each wrapper.
---
 pkgs/by-name/di/discord/linux.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/di/discord/linux.nix b/pkgs/by-name/di/discord/linux.nix
index 3f9782c147e2..392fc60771e6 100644
--- a/pkgs/by-name/di/discord/linux.nix
+++ b/pkgs/by-name/di/discord/linux.nix
@@ -75,6 +75,7 @@
   libxrender,
   libxkbcommon,
   pango,
+  pciutils,
   pipewire,
   libappindicator,
   libdbusmenu,
@@ -132,6 +133,7 @@ let
         libxcb
         libxkbcommon
         pango
+        pciutils
         pipewire
         libxscrnsaver
         libappindicator
