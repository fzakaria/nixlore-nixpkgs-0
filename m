From: "Emilia" <emilia@emilia.codes>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] finalmouse-udev-rules: add updateScript
Date: Wed, 28 Oct 2026 21:32:13 +0000
Message-ID: <580241.patch.45f0a9cd308d@nixpkgs.nixlore.dev>
In-Reply-To: <580241@nixpkgs.nixlore.dev>
References: <580241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580241/commits/45f0a9cd308dc00f6a87428f8b11e58b0f3da7df
X-GitHub-Login: Emiliaaah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/finalmouse-udev-rules/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fi/finalmouse-udev-rules/package.nix b/pkgs/by-name/fi/finalmouse-udev-rules/package.nix
index ae9a1b712f92..9ec09fc0db33 100644
--- a/pkgs/by-name/fi/finalmouse-udev-rules/package.nix
+++ b/pkgs/by-name/fi/finalmouse-udev-rules/package.nix
@@ -30,6 +30,8 @@ stdenv.mkDerivation {
     runHook postInstall
   '';
 
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
   meta = {
     homepage = "https://github.com/teamfinalmouse/xpanel-linux-permissions";
     description = "udev rules that give NixOS permission to communicate with Finalmouse devices";
