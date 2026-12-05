From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/sshd: add ecdsa-sha2-nistp384 host key
Date: Sat, 05 Dec 2026 20:54:02 +0000
Message-ID: <598101.patch.80d2e100059c@nixpkgs.nixlore.dev>
In-Reply-To: <598101@nixpkgs.nixlore.dev>
References: <598101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598101/commits/80d2e100059c8aca12e47cccc97132daa4d6b750
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is useful for users targetting a security level of > 128 bits, while offering broader compatibility (clients, TPM2) than ssh-mldsa44-ed25519, and better performance than RSA 4096.

Assisted-by: Antigravity 1.5.3 (Gemini 4 Neon)
---
 nixos/doc/manual/release-notes/rl-2705.section.md | 2 ++
 nixos/modules/services/networking/ssh/sshd.nix    | 5 +++++
 2 files changed, 7 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 8bcecc62dbc1..762a415ca3b2 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -38,4 +38,6 @@
 
 - `limine-install-ng`, a Rust rewrite of the Limine bootloader installer, is available for testing. It removes Python from the installer closure and can be enabled with {option}`boot.loader.limine.enableNg`. Unlike the Python installer, it fails the installation when `limine bios-install`, `limine enroll-config` or `sbctl` fail instead of ignoring the error. The Python installer is deprecated and is planned to be replaced by `limine-install-ng` in a future release, so please report any issues.
 
+- `services.openssh` now generates an ECDSA NIST P-384 host key at {file}`/etc/ssh/ssh_host_ecdsa_nistp384_key` by default.
+
 - `services.hister` was renamed to `services.nogon`, existing data at `/var/lib/hister` should continue working till nixos 27.11.
diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
index 33ff36f47ca0..fe8d1ecac28a 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -384,6 +384,11 @@ in
             type = "mldsa44-ed25519";
             path = "/etc/ssh/ssh_host_mldsa44_ed25519_key";
           }
+          {
+            type = "ecdsa";
+            bits = 384;
+            path = "/etc/ssh/ssh_host_ecdsa_nistp384_key";
+          }
         ];
         example = [
           {
