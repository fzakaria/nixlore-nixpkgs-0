From: "Filippo-Galli" <filippo.galli.cr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bintools-wrapper: avoid locale-dependent tool variable names
Date: Fri, 30 Oct 2026 16:49:19 +0000
Message-ID: <581050.patch.8a5ef997ef69@nixpkgs.nixlore.dev>
In-Reply-To: <581050@nixpkgs.nixlore.dev>
References: <581050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581050/commits/8a5ef997ef69101bd881717b6be2439eb278b442
X-GitHub-Login: Filippo-Galli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bintools-wrapper/setup-hook.sh              | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/build-support/bintools-wrapper/setup-hook.sh b/pkgs/build-support/bintools-wrapper/setup-hook.sh
index 1d67e65baf20..d319cd68aae7 100644
--- a/pkgs/build-support/bintools-wrapper/setup-hook.sh
+++ b/pkgs/build-support/bintools-wrapper/setup-hook.sh
@@ -54,15 +54,16 @@ fi
 
 export NIX_BINTOOLS${role_post}=@out@
 
-for cmd in \
-    ar as ld nm objcopy objdump readelf ranlib strip strings size windres rc
+for tool in \
+    ar:AR as:AS ld:LD nm:NM objcopy:OBJCOPY objdump:OBJDUMP readelf:READELF \
+    ranlib:RANLIB strip:STRIP strings:STRINGS size:SIZE windres:WINDRES rc:RC
 do
-    if
-        PATH=$_PATH type -p "@targetPrefix@${cmd}" > /dev/null
-    then
-        upper_case="$(echo "$cmd" | tr "a-z" "A-Z")"
-        export "${upper_case}${role_post}=@targetPrefix@${cmd}";
+    cmd="${tool%:*}"
+    upper_case="${tool#*:}"
+    if PATH=$_PATH type -p "@targetPrefix@${cmd}" > /dev/null; then
+        export "${upper_case}${role_post}=@targetPrefix@${cmd}"
     fi
+
 done
 
 # If there is no `<prefix>rc`, but there is a `<prefix>windres`, define
@@ -80,4 +81,4 @@ fi
 export NIX_HARDENING_ENABLE
 
 # No local scope in sourced file
-unset -v role_post cmd upper_case
+unset -v role_post cmd upper_case tool
