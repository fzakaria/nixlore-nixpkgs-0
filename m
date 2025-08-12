From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/netbird: deprecate phases
Date: Tue, 12 Aug 2025 20:40:59 +0000
Message-ID: <433198.patch.864a873db9b6@nixpkgs.nixlore.dev>
In-Reply-To: <433198@nixpkgs.nixlore.dev>
References: <433198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433198/commits/864a873db9b6986830cfde97629e47d665dfb357
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/netbird.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/netbird.nix b/nixos/modules/services/networking/netbird.nix
index 9d47901baffb..7c3fe93a5678 100644
--- a/nixos/modules/services/networking/netbird.nix
+++ b/nixos/modules/services/networking/netbird.nix
@@ -295,8 +295,7 @@ in
                     name = "${cfg.package.name}-wrapper-${client.name}";
                     meta.mainProgram = mkBin "netbird";
                     nativeBuildInputs = with pkgs; [ makeWrapper ];
-                    phases = [ "installPhase" ];
-                    installPhase = concatStringsSep "\n" [
+                    buildCommand = concatStringsSep "\n" [
                       ''
                         mkdir -p "$out/bin"
                         makeWrapper ${lib.getExe cfg.package} "$out/bin/${mkBin "netbird"}" \
