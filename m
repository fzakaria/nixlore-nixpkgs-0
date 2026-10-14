From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/42] noriskclient-launcher-unwrapped: install AppStream metainfo
Date: Wed, 14 Oct 2026 21:22:37 +0000
Message-ID: <574150.patch.043b10540a2c@nixpkgs.nixlore.dev>
In-Reply-To: <574150@nixpkgs.nixlore.dev>
References: <574150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574150/commits/043b10540a2ce99b1ac5e7e506a833f77581d748
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/no/noriskclient-launcher-unwrapped/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/no/noriskclient-launcher-unwrapped/package.nix b/pkgs/by-name/no/noriskclient-launcher-unwrapped/package.nix
index 571a6837f3b0..883f1be6b5d7 100644
--- a/pkgs/by-name/no/noriskclient-launcher-unwrapped/package.nix
+++ b/pkgs/by-name/no/noriskclient-launcher-unwrapped/package.nix
@@ -78,6 +78,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     --set-key="Categories" --set-value="Game" \
     --set-key="Keywords" --set-value="nrc;minecraft;mc;" \
     $out/share/applications/NoRisk\ Launcher.desktop
+
+    install -Dm644 packaging/gg.norisk.NoRiskClientLauncherV3.metainfo.xml -t $out/share/metainfo
   '';
 
   passthru.updateScript = nix-update-script { };
