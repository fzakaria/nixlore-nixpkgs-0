From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustPlatform: be explicit when cargoDeps is not set instead of failing to unpack
Date: Sat, 15 Aug 2026 16:57:11 +0000
Message-ID: <553035.patch.2b528eba78e4@nixpkgs.nixlore.dev>
In-Reply-To: <553035@nixpkgs.nixlore.dev>
References: <553035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553035/commits/2b528eba78e4fbbdb4bd79f0dd088a9dada9a3bc
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/hooks/cargo-setup-hook.sh | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/build-support/rust/hooks/cargo-setup-hook.sh b/pkgs/build-support/rust/hooks/cargo-setup-hook.sh
index 4ba6760a1a23..fff863d9ae63 100644
--- a/pkgs/build-support/rust/hooks/cargo-setup-hook.sh
+++ b/pkgs/build-support/rust/hooks/cargo-setup-hook.sh
@@ -8,6 +8,11 @@ cargoSetupPostUnpackHook() {
     # it writable. If we're using a tarball, the unpackFile hook already handles
     # this for us automatically.
     if [ -z $cargoVendorDir ]; then
+        if [ -z "$cargoDeps" ]; then
+            echo "ERROR: Missing cargoDeps"
+            exit 1
+        fi
+
         if [ -d "$cargoDeps" ]; then
             local dest=$(stripHash "$cargoDeps")
             cp -Lr --reflink=auto -- "$cargoDeps" "$dest"
