From: "Michael Bishop" <cleverca22@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] toxvpn: fix a warning when building the nixos service
Date: Sat, 31 Oct 2026 07:35:30 +0000
Message-ID: <581289.patch.f1394d9c9ae5@nixpkgs.nixlore.dev>
In-Reply-To: <581289@nixpkgs.nixlore.dev>
References: <581289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581289/commits/f1394d9c9ae52b78eb3dc211798c59e8ed3e9056
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

getExe: Package toxvpn-git does not have the meta.mainProgram attribute.
---
 pkgs/by-name/to/toxvpn/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/to/toxvpn/package.nix b/pkgs/by-name/to/toxvpn/package.nix
index 68452402f397..5e08e6cd2c6f 100644
--- a/pkgs/by-name/to/toxvpn/package.nix
+++ b/pkgs/by-name/to/toxvpn/package.nix
@@ -54,6 +54,7 @@ stdenv.mkDerivation {
     description = "Powerful tool that allows one to make tunneled point to point connections over Tox";
     homepage = "https://github.com/cleverca22/toxvpn";
     license = lib.licenses.gpl3;
+    mainProgram = "toxvpn";
     maintainers = with lib.maintainers; [
       cleverca22
       craigem
