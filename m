From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/nixos-containers: create load bearing /usr/bin
Date: Sun, 08 Feb 2026 23:30:59 +0000
Message-ID: <488523.patch.b9f2fa1c7dc9@nixpkgs.nixlore.dev>
In-Reply-To: <488523@nixpkgs.nixlore.dev>
References: <488523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488523/commits/b9f2fa1c7dc9ae378c5bff43f45fc5c3fd149ae9
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

/usr/bin is load bearing and needs to be inside a root before nspawn
will pivot to it.

This will allow us to drop systemd/0003-Fix-NixOS-containers.patch
---
 nixos/modules/virtualisation/nixos-containers.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
index 9f67f937c2f1..ad0121a48498 100644
--- a/nixos/modules/virtualisation/nixos-containers.nix
+++ b/nixos/modules/virtualisation/nixos-containers.nix
@@ -92,6 +92,7 @@ let
     # Declare root explicitly to avoid shellcheck warnings, it comes from the env
     declare root
 
+    mkdir -p "$root/usr/bin"
     mkdir -p "$root/etc" "$root/var/lib"
     chmod 0755 "$root/etc" "$root/var/lib"
     mkdir -p "$root/var/lib/private" "$root/root" /run/nixos-containers
