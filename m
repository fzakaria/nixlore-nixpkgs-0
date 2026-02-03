From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lima: mark as insecure if older than version 2.x
Date: Tue, 03 Feb 2026 17:00:34 +0000
Message-ID: <486606.patch.bfd696ad8707@nixpkgs.nixlore.dev>
In-Reply-To: <486606@nixpkgs.nixlore.dev>
References: <486606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486606/commits/bfd696ad87079a1bd25328d3b3f5de5ff7c5a632
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lima/source.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/lima/source.nix b/pkgs/by-name/li/lima/source.nix
index 3d6d631181f9..99259ed5e823 100644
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
