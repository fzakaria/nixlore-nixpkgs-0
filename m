From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/42] devpod-desktop: install AppStream metainfo
Date: Wed, 14 Oct 2026 21:22:54 +0000
Message-ID: <574150.patch.5ab6af96eed8@nixpkgs.nixlore.dev>
In-Reply-To: <574150@nixpkgs.nixlore.dev>
References: <574150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574150/commits/5ab6af96eed841ccf567ffa17c985b558b8c071c
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/development/tools/devpod/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/devpod/default.nix b/pkgs/development/tools/devpod/default.nix
index 9151e64806a9..4f80ecb18eb0 100644
--- a/pkgs/development/tools/devpod/default.nix
+++ b/pkgs/development/tools/devpod/default.nix
@@ -164,6 +164,8 @@ let
         for dir in "$out"/share/icons/hicolor/*/apps; do
           mv "$dir/DevPod Desktop.png" "$dir/DevPod-Desktop.png"
         done
+
+        install -Dm644 flatpak/DevPod.metainfo.xml $out/share/metainfo/sh.loft.devpod.metainfo.xml
       ''
       + ''
         # propagate the `devpod` command
