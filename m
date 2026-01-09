From: "Ananth Bhaskararaman" <antsub@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] prometheus-libvirt-exporter: add mainProgram
Date: Fri, 09 Jan 2026 14:32:50 +0000
Message-ID: <478425.patch.a641c717ae4a@nixpkgs.nixlore.dev>
In-Reply-To: <478425@nixpkgs.nixlore.dev>
References: <478425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478425/commits/a641c717ae4a35500368af8b7f6da7bea0bc4b20
X-GitHub-Login: ananthb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add mainProgram meta attribute so the exporter NixOS module uses the
correct binary path in its systemd service.
---
 pkgs/by-name/pr/prometheus-libvirt-exporter/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pr/prometheus-libvirt-exporter/package.nix b/pkgs/by-name/pr/prometheus-libvirt-exporter/package.nix
index 2f6862ac6dcd..97d8506cc77c 100644
--- a/pkgs/by-name/pr/prometheus-libvirt-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-libvirt-exporter/package.nix
@@ -30,5 +30,6 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/Tinkoff/libvirt-exporter";
     license = lib.licenses.asl20;
     maintainers = [ ];
+    mainProgram = "libvirt-exporter";
   };
 })
