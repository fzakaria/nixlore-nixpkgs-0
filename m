From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] grpc-health-probe: Set upstream tags and ldflags for version
Date: Wed, 12 Nov 2025 21:48:39 +0000
Message-ID: <461058.patch.3b099510456d@nixpkgs.nixlore.dev>
In-Reply-To: <461058@nixpkgs.nixlore.dev>
References: <461058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461058/commits/3b099510456d2c3435314b56a090c1065dd142c5
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grpc-health-probe/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/gr/grpc-health-probe/package.nix b/pkgs/by-name/gr/grpc-health-probe/package.nix
index 000995b1879c..ed64b3eb2221 100644
--- a/pkgs/by-name/gr/grpc-health-probe/package.nix
+++ b/pkgs/by-name/gr/grpc-health-probe/package.nix
@@ -15,6 +15,15 @@ buildGoModule rec {
     hash = "sha256-/7Xxti2QOClWRo6EwHRb369+x/NeT6LHhDDyIJSHv00=";
   };
 
+  tags = [
+    "netgo"
+  ];
+
+  ldflags = [
+    "-w"
+    "-X main.versionTag=${version}"
+  ];
+
   vendorHash = "sha256-9NDSkfHUa6xfLByjtuDMir2UM5flaKhD6jZDa71D+0w=";
 
   meta = with lib; {
