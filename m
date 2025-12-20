From: "Tobias M" <tobias@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gradle: reduce keytool noise
Date: Sat, 20 Dec 2025 02:01:03 +0000
Message-ID: <472580.patch.b3d1604ae137@nixpkgs.nixlore.dev>
In-Reply-To: <472580@nixpkgs.nixlore.dev>
References: <472580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472580/commits/b3d1604ae137eefd34c2f7878d4967fe18c33765
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

keytool is very chatty when prompting about whether the accept the newly
generated certificate. Instead of passing a y via stdin, simply use the
-noprompt flag to indicate we're running non-interactively.
In practice, this declutters Gradle build logs.
---
 pkgs/development/tools/build-managers/gradle/setup-hook.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/gradle/setup-hook.sh b/pkgs/development/tools/build-managers/gradle/setup-hook.sh
index 6c9c927f0c45..8b057093712c 100644
--- a/pkgs/development/tools/build-managers/gradle/setup-hook.sh
+++ b/pkgs/development/tools/build-managers/gradle/setup-hook.sh
@@ -9,7 +9,7 @@ gradleConfigureHook() {
         if [ -z "${MITM_CACHE_KEYSTORE-}" ]; then
             MITM_CACHE_KEYSTORE="$MITM_CACHE_CERT_DIR/keystore"
             MITM_CACHE_KS_PWD="$(head -c10 /dev/random | base32)"
-            echo y | @jdk@/bin/keytool -importcert -file "$MITM_CACHE_CA" -alias alias -keystore "$MITM_CACHE_KEYSTORE" -storepass "$MITM_CACHE_KS_PWD"
+            @jdk@/bin/keytool -importcert -noprompt -file "$MITM_CACHE_CA" -alias alias -keystore "$MITM_CACHE_KEYSTORE" -storepass "$MITM_CACHE_KS_PWD"
         fi
         gradleFlagsArray+=(-Dhttp.proxyHost="$MITM_CACHE_HOST" -Dhttp.proxyPort="$MITM_CACHE_PORT")
         gradleFlagsArray+=(-Dhttps.proxyHost="$MITM_CACHE_HOST" -Dhttps.proxyPort="$MITM_CACHE_PORT")
