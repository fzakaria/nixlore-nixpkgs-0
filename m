From: "hatch01" <42416805+hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] john: add olefile deps to fix office2john.py
Date: Mon, 15 Jun 2026 10:20:09 +0000
Message-ID: <531939.patch.8a661c3eb1e4@nixpkgs.nixlore.dev>
In-Reply-To: <531939@nixpkgs.nixlore.dev>
References: <531939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531939/commits/8a661c3eb1e4bf4c7bdff7c980ff0bcd986ada21
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/john/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/jo/john/package.nix b/pkgs/by-name/jo/john/package.nix
index ffb0d96558b1..7378febe2b92 100644
--- a/pkgs/by-name/jo/john/package.nix
+++ b/pkgs/by-name/jo/john/package.nix
@@ -95,6 +95,10 @@ stdenv.mkDerivation {
       scapy
       lxml
     ])
+    # For office2john.py
+    ++ (with python3Packages; [
+      olefile
+    ])
     ++ (with perlPackages; [
       # For pass_gen.pl
       DigestMD4
