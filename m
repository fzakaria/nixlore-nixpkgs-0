From: "Darcy Owens" <owens.darcy67@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] fabricmanager: update phases used during fabricmanager build
Date: Sat, 07 Feb 2026 06:25:17 +0000
Message-ID: <487858.patch.cfc21efaf3b1@nixpkgs.nixlore.dev>
In-Reply-To: <487858@nixpkgs.nixlore.dev>
References: <487858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487858/commits/cfc21efaf3b14e97da184532607a2cfddff13177
X-GitHub-Login: ItsAzM8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switch back to using just the unpackPhase and installPhase as was the case in nixpkgs 25.05 and earlier. Re-enabling all the phases seems to have broken fabricmanager installs.
---
 pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix b/pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix
index 4d4e61a5942f..a20ed4a516e5 100644
--- a/pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix
@@ -17,6 +17,11 @@ let
 in
 
 stdenv.mkDerivation rec {
+  phases = [
+    "unpackPhase"
+    "installPhase"
+  ];
+
   pname = "fabricmanager";
   version = fmver;
   src = fetchurl {
