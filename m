From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/g3proxy: run proxy with --systemd --control-dir %t/g3proxy
Date: Sat, 19 Jul 2025 23:39:55 +0000
Message-ID: <426783.patch.f0e5db702169@nixpkgs.nixlore.dev>
In-Reply-To: <426783@nixpkgs.nixlore.dev>
References: <426783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426783/commits/f0e5db702169812273ee90be9dd46010df41a871
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/g3proxy.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/g3proxy.nix b/nixos/modules/services/networking/g3proxy.nix
index 6df4f37b1123..bdcc8e2e36b7 100644
--- a/nixos/modules/services/networking/g3proxy.nix
+++ b/nixos/modules/services/networking/g3proxy.nix
@@ -54,7 +54,7 @@ in
           let
             g3proxy-yaml = settingsFormat.generate "g3proxy.yaml" cfg.settings;
           in
-          "${lib.getExe cfg.package} --config-file ${g3proxy-yaml}";
+          "${lib.getExe cfg.package} --config-file ${g3proxy-yaml} --systemd --control-dir %t/g3proxy";
 
         WorkingDirectory = "/var/lib/g3proxy";
         StateDirectory = "g3proxy";
