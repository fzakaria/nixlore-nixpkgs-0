From: =?utf-8?q?D=C3=A1vid_Szak=C3=A1llas?= <5807322+dszakallas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add ldflags to kubeconform
Date: Tue, 19 Aug 2025 19:25:08 +0000
Message-ID: <435075.patch.c2a8a9b6eca3@nixpkgs.nixlore.dev>
In-Reply-To: <435075@nixpkgs.nixlore.dev>
References: <435075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435075/commits/c2a8a9b6eca3d05c78327a4e57f89603b289d877
X-GitHub-Login: dszakallas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubeconform/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ku/kubeconform/package.nix b/pkgs/by-name/ku/kubeconform/package.nix
index 2fcf666b5d40..6c9ce5ce1feb 100644
--- a/pkgs/by-name/ku/kubeconform/package.nix
+++ b/pkgs/by-name/ku/kubeconform/package.nix
@@ -15,6 +15,12 @@ buildGoModule rec {
     sha256 = "sha256-FTUPARckpecz1V/Io4rY6SXhlih3VJr/rTGAiik4ALA=";
   };
 
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=v${version}"
+  ];
+
   vendorHash = null;
 
   meta = with lib; {
