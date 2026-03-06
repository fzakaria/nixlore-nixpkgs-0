From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lima: mark as insecure if older than version 2.x
Date: Fri, 06 Mar 2026 18:54:58 +0000
Message-ID: <497311.patch.dcd7a3b65bea@nixpkgs.nixlore.dev>
In-Reply-To: <497311@nixpkgs.nixlore.dev>
References: <497311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497311/commits/dcd7a3b65beaa998739c229bb9bb1abb88bb1d64
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bfd696ad87079a1bd25328d3b3f5de5ff7c5a632)
---
 pkgs/by-name/li/lima/source.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/lima/source.nix b/pkgs/by-name/li/lima/source.nix
index 00302701f920..56faa1f84ca9 100644
--- a/pkgs/by-name/li/lima/source.nix
+++ b/pkgs/by-name/li/lima/source.nix
@@ -21,6 +21,7 @@ in
   meta = {
     homepage = "https://github.com/lima-vm/lima";
     changelog = "https://github.com/lima-vm/lima/releases/tag/v${version}";
+    knownVulnerabilities = lib.optional (lib.versionOlder version "2") "Lima version ${version} is EOL. See https://lima-vm.io/docs/releases/.";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       anhduy
