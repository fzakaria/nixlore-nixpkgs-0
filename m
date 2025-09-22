From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] beetsPackages.copyartifacts: mark as broken
Date: Mon, 22 Sep 2025 11:58:11 +0000
Message-ID: <445208.patch.180bb5233e12@nixpkgs.nixlore.dev>
In-Reply-To: <445208@nixpkgs.nixlore.dev>
References: <445208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445208/commits/180bb5233e12e5ca3e61a719bad6526500906d74
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/beets/plugins/copyartifacts.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/audio/beets/plugins/copyartifacts.nix b/pkgs/tools/audio/beets/plugins/copyartifacts.nix
index 717d8624eb94..49bc0dadf797 100644
--- a/pkgs/tools/audio/beets/plugins/copyartifacts.nix
+++ b/pkgs/tools/audio/beets/plugins/copyartifacts.nix
@@ -56,5 +56,7 @@ python3Packages.buildPythonApplication rec {
     changelog = "https://github.com/adammillerio/beets-copyartifacts/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     inherit (beets.meta) platforms;
+    # Isn't compatible with beets >= 2.3
+    broken = true;
   };
 }
