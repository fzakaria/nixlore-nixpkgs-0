From: =?utf-8?q?Christian_K=C3=B6gler?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemd: fix ssh-generator
Date: Sat, 04 Apr 2026 21:08:45 +0000
Message-ID: <506755.patch.1a4847bdf836@nixpkgs.nixlore.dev>
In-Reply-To: <506755@nixpkgs.nixlore.dev>
References: <506755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506755/commits/1a4847bdf836bcfa78fddecb27aa0e99a338e001
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The systemd-ssh-generator generates sshd-vsock.socket files with an invalid
reference to /usr/lib/ .

systemd-ssh-generator is use when NixOS is started with systemd-vmspawn.
---
 pkgs/os-specific/linux/systemd/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 1ea50a69c82f..efbb29926712 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -253,6 +253,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     substituteInPlace src/basic/path-util.h --replace "@defaultPathNormal@" "${placeholder "out"}/bin/"
+    substituteInPlace src/ssh-generator/ssh-generator.c \
+      --replace "/usr/lib/systemd/" "${placeholder "out"}/lib/systemd/"
   ''
   + lib.optionalString withLibBPF ''
     substituteInPlace meson.build \
