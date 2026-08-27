From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/tests/systemd-boot: fix bootCountingSpecialisation race
Date: Thu, 27 Aug 2026 20:11:44 +0000
Message-ID: <557150.patch.1252261f7463@nixpkgs.nixlore.dev>
In-Reply-To: <557150@nixpkgs.nixlore.dev>
References: <557150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557150/commits/1252261f74633ad91a6d651aa21b1dba67913241
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

check_generation globs the boot entries while systemd-bless-boot may
still be renaming them, so grep can hit a vanished file. Wait for the
service first, like the bootCounting test does.

Assisted-by: Claude:claude-fable-5
---
 nixos/tests/systemd-boot.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/systemd-boot.nix b/nixos/tests/systemd-boot.nix
index 2fd9adc7d9b9..2d24c5a12555 100644
--- a/nixos/tests/systemd-boot.nix
+++ b/nixos/tests/systemd-boot.nix
@@ -932,6 +932,8 @@ in
               "test -e /sys/firmware/efi/efivars/LoaderBootCountPath-4a67b082-0a4c-41cf-b6c7-440b29bb8c4f"
           )
 
+          # systemd-bless-boot should have already removed the "+2" suffix from the boot entry
+          machine.wait_for_unit("systemd-bless-boot.service")
           check_generation(1)
           check_current_system(orig)
 
