From: "epicrazzmatazz" <epicrazzmatazz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/suricata: ProtectProc = true -> "invisible"
Date: Sat, 05 Sep 2026 20:51:00 +0000
Message-ID: <560324.patch.986c97cb56f2@nixpkgs.nixlore.dev>
In-Reply-To: <560324@nixpkgs.nixlore.dev>
References: <560324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560324/commits/986c97cb56f27c1f3e0edf3d72a2cae9234967b3
X-GitHub-Login: epicrazzmatazz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ProtectProc is not a boolean but a string, so this setting did nothing.
Set it to "invisible" per upstream (systemd) recommendation.
---
 nixos/modules/services/networking/suricata/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/suricata/default.nix b/nixos/modules/services/networking/suricata/default.nix
index 2e17655fc1e8..b0aaa997315c 100644
--- a/nixos/modules/services/networking/suricata/default.nix
+++ b/nixos/modules/services/networking/suricata/default.nix
@@ -272,7 +272,7 @@ in
               LockPersonality = true;
               MemoryDenyWriteExecute = true;
               ProtectHostname = true;
-              ProtectProc = true;
+              ProtectProc = "invisible";
               ProtectKernelLogs = true;
               ProtectKernelModules = true;
               ProtectKernelTunables = true;
