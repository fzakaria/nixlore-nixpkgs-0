From: "Daniel Kilimnik" <daniel@neodyme.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] arduino-create-agent: exclude design package
Date: Sat, 14 Feb 2026 19:11:35 +0000
Message-ID: <490478.patch.3682e90ba2f9@nixpkgs.nixlore.dev>
In-Reply-To: <490478@nixpkgs.nixlore.dev>
References: <490478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490478/commits/3682e90ba2f98b39808ce6bba4c4038d588834dd
X-GitHub-Login: kilimnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arduino-create-agent/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ar/arduino-create-agent/package.nix b/pkgs/by-name/ar/arduino-create-agent/package.nix
index 4b5883ffc5d6..e491c267835e 100644
--- a/pkgs/by-name/ar/arduino-create-agent/package.nix
+++ b/pkgs/by-name/ar/arduino-create-agent/package.nix
@@ -21,6 +21,10 @@ buildGo124Module rec {
     ./updater.patch
   ];
 
+  excludedPackages = [
+    "design"
+  ];
+
   vendorHash = "sha256-Nrw7l3nV1sMVWs1HECQJYohKiD0gPvWQOLD7eohEd1A=";
 
   ldflags = [
