From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] ld-wrapper: add hook to check for --high-entropy-va on cygwin
Date: Tue, 30 Sep 2025 16:24:54 +0000
Message-ID: <447520.patch.9509da1b2b5d@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520/commits/9509da1b2b5d76ede838d479e9221252119ecad8
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bintools-wrapper/cygwin-ld-wrapper-hook.sh            | 8 ++++++++
 pkgs/build-support/bintools-wrapper/default.nix           | 4 ++++
 2 files changed, 12 insertions(+)
 create mode 100644 pkgs/build-support/bintools-wrapper/cygwin-ld-wrapper-hook.sh

diff --git a/pkgs/build-support/bintools-wrapper/cygwin-ld-wrapper-hook.sh b/pkgs/build-support/bintools-wrapper/cygwin-ld-wrapper-hook.sh
new file mode 100644
index 000000000000..8587b93cdd72
--- /dev/null
+++ b/pkgs/build-support/bintools-wrapper/cygwin-ld-wrapper-hook.sh
@@ -0,0 +1,8 @@
+for x in ${extraBefore+"${extraBefore[@]}"} \
+           ${params+"${params[@]}"} \
+           ${extraAfter+"${extraAfter[@]}"}; do
+  if [[ $x == --high-entropy-va ]]; then
+    echo "ld-wrapper: --high-entropy-va will cause instability on cygwin" >&2
+    exit 1
+  fi
+done
diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
index 36b121378be4..984d5eb3a34d 100644
--- a/pkgs/build-support/bintools-wrapper/default.nix
+++ b/pkgs/build-support/bintools-wrapper/default.nix
@@ -385,6 +385,10 @@ stdenvNoCC.mkDerivation {
       hardening_unsupported_flags+=" relro bindnow"
     ''
 
+    + optionalString targetPlatform.isCygwin ''
+      cp ${./cygwin-ld-wrapper-hook.sh} $out/nix-support/ld-wrapper-hook
+    ''
+
     + optionalString (libc != null && targetPlatform.isAvr) ''
       for isa in avr5 avr3 avr4 avr6 avr25 avr31 avr35 avr51 avrxmega2 avrxmega4 avrxmega5 avrxmega6 avrxmega7 tiny-stack; do
         echo "-L${getLib libc}/avr/lib/$isa" >> $out/nix-support/libc-cflags
