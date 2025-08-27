From: "Jacek Galowicz" <jacek@galowicz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemd: Add sysupdated flag
Date: Wed, 27 Aug 2025 17:23:52 +0000
Message-ID: <437589.patch.d6467b381486@nixpkgs.nixlore.dev>
In-Reply-To: <437589@nixpkgs.nixlore.dev>
References: <437589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437589/commits/d6467b381486903d29e05f868a92737febc98b76
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/systemd/default.nix | 2 ++
 pkgs/top-level/all-packages.nix            | 1 +
 2 files changed, 3 insertions(+)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 1a29a6306c9a..9dac20a36267 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -153,6 +153,7 @@
   withShellCompletions ? true,
   withSysusers ? true,
   withSysupdate ? true,
+  withSysupdateD ? true,
   withTimedated ? true,
   withTimesyncd ? true,
   withTpm2Tss ? true,
@@ -188,6 +189,7 @@ assert withHomed -> withPam;
 assert withHomed -> withOpenSSL;
 assert withFido2 -> withOpenSSL;
 assert withSysupdate -> withOpenSSL;
+assert withSysupdateD -> withSysupdate;
 assert withImportd -> (withGcrypt || withOpenSSL);
 assert withUkify -> (withEfi && withBootloader);
 assert withRepart -> withCryptsetup;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 49d6307bd104..29ee2dcdbae0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10792,6 +10792,7 @@ with pkgs;
     withResolved = false;
     withShellCompletions = false;
     withSysupdate = false;
+    withSysupdateD = false;
     withSysusers = false;
     withTimedated = false;
     withTimesyncd = false;
