From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/orca: Fix systemd unit
Date: Sat, 15 Nov 2025 15:29:53 +0000
Message-ID: <461953.patch.4abaad7d578e@nixpkgs.nixlore.dev>
In-Reply-To: <461953@nixpkgs.nixlore.dev>
References: <461953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461953/commits/4abaad7d578e837fb5e5d8bb01c897127ff987a5
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new systemd unit has `WantedBy=graphical-session.target`, and
`ExecStart=orca` needs to be patched to the absolute path.
---
 nixos/modules/services/accessibility/orca.nix | 1 +
 pkgs/by-name/or/orca/package.nix              | 1 +
 2 files changed, 2 insertions(+)

diff --git a/nixos/modules/services/accessibility/orca.nix b/nixos/modules/services/accessibility/orca.nix
index 2ae7c4514edd..f4b65e4d930d 100644
--- a/nixos/modules/services/accessibility/orca.nix
+++ b/nixos/modules/services/accessibility/orca.nix
@@ -21,6 +21,7 @@ in
   config = mkIf cfg.enable {
     environment.systemPackages = [ cfg.package ];
     systemd.packages = [ cfg.package ];
+    systemd.user.services.orca.wantedBy = [ "graphical-session.target" ];
     services.speechd.enable = true;
   };
 }
diff --git a/pkgs/by-name/or/orca/package.nix b/pkgs/by-name/or/orca/package.nix
index fcbd6f2fc765..2016bd025d7d 100644
--- a/pkgs/by-name/or/orca/package.nix
+++ b/pkgs/by-name/or/orca/package.nix
@@ -104,6 +104,7 @@ python3.pkgs.buildPythonApplication rec {
 
   preFixup = ''
     makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+    substituteInPlace $out/lib/systemd/user/orca.service --replace-fail ExecStart=orca ExecStart=$out/bin/orca
   '';
 
   passthru = {
