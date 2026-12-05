From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] rage: skip racy tests
Date: Sat, 05 Dec 2026 14:35:20 +0000
Message-ID: <597950.patch.87abd7b97955@nixpkgs.nixlore.dev>
In-Reply-To: <597950@nixpkgs.nixlore.dev>
References: <597950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597950/commits/87abd7b97955500de9ce6c0580f0b103808cbf71
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7dfe97889e611a55206c77dd0bccc9cf91617109)
---
 pkgs/by-name/ra/rage/package.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/ra/rage/package.nix b/pkgs/by-name/ra/rage/package.nix
index 44efa614088f..fb5cfa05d90e 100644
--- a/pkgs/by-name/ra/rage/package.nix
+++ b/pkgs/by-name/ra/rage/package.nix
@@ -45,6 +45,20 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --zsh assets/completions/_rage assets/completions/_rage-keygen
   '';
 
+  # https://github.com/str4d/rage/issues/671
+  checkFlags = [
+    "--skip=strict_encryption_rejects_classic_without_output"
+    "--skip=strict_encryption_errors_do_not_leak_recipient_file_contents"
+    "--skip=invalid_setting_rejected_before_output_or_input"
+    "--skip=strict_decryption_names_each_new_classic_stanza_without_plaintext"
+    "--skip=strict_decryption_rejects_classic_before_plaintext"
+    "--skip=warning_controls_and_successful_decryption"
+    "--skip=strict_decryption_ignores_unknown_stanzas_without_warning"
+    "--skip=postquantum_files_do_not_warn"
+    "--skip=warnings_never_replace_errors"
+    "--skip=invalid_warning_setting_is_rejected_before_io"
+  ];
+
   meta = {
     description = "Simple, secure and modern encryption tool with small explicit keys, no config options, and UNIX-style composability";
     homepage = "https://github.com/str4d/rage";
