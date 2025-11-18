From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/temporal: tests: Use 2 cores
Date: Tue, 18 Nov 2025 15:15:56 +0000
Message-ID: <462916.patch.d342a4a6e8df@nixpkgs.nixlore.dev>
In-Reply-To: <462916@nixpkgs.nixlore.dev>
References: <462916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462916/commits/d342a4a6e8dfc1ceb0b9ed3e470aa5c6c8a7ad16
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/temporal.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/temporal.nix b/nixos/tests/temporal.nix
index fe5d27f901f8..7d0c651ce7bb 100644
--- a/nixos/tests/temporal.nix
+++ b/nixos/tests/temporal.nix
@@ -9,6 +9,8 @@
       temporal =
         { config, pkgs, ... }:
         {
+          virtualisation.cores = 2;
+
           networking.firewall.allowedTCPPorts = [ 7233 ];
 
           environment.systemPackages = [
