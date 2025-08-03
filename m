From: "Adriaan de Groot" <groot@kde.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] CI: update to current matrix-notifications
Date: Sun, 03 Aug 2025 13:23:01 +0000
Message-ID: <430636.patch.a25101d1bd83@nixpkgs.nixlore.dev>
In-Reply-To: <430636@nixpkgs.nixlore.dev>
References: <430636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430636/commits/a25101d1bd838e17bebb4bddba033e653070f272
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../src/.github/workflows/nightly-neon.yml    | 16 +++++++-------
 .../src/.github/workflows/push.yml            | 21 ++++++++++++++-----
 2 files changed, 23 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/.github/workflows/nightly-neon.yml b/pkgs/by-name/ca/calamares-nixos-extensions/src/.github/workflows/nightly-neon.yml
index a8252d69b4e0..f40c800d478f 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/.github/workflows/nightly-neon.yml
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/.github/workflows/nightly-neon.yml
@@ -33,7 +33,7 @@ jobs:
       - name: "prepare env"
         run: |
           sudo apt-get update
-          sudo apt-get -y install git-core
+          sudo apt-get -y install git-core jq
           sudo apt-get -y install \
             build-essential \
             cmake \
@@ -83,18 +83,16 @@ jobs:
         working-directory: ${{ env.BUILDDIR }}
         run: make install VERBOSE=1
       - name: "notify: ok"
-        uses: rectalogic/notify-irc@v1
         if: ${{ success() && github.repository == 'calamares/calamares-extensions' }}
+        uses: ./.github/actions/notify-push
         with:
-          server: chat.freenode.net
-          nickname: cala-ci
-          channel: "#calamares"
+          token: ${{ secrets.MATRIX_TOKEN }}
+          room: ${{ secrets.MATRIX_ROOM }}
           message: "OK ${{ github.workflow }} in ${{ github.repository }} ${{ steps.pre_build.outputs.message }}"
       - name: "notify: fail"
-        uses: rectalogic/notify-irc@v1
         if: ${{ failure() && github.repository == 'calamares/calamares' }}
+        uses: ./.github/actions/notify-push
         with:
-          server: chat.freenode.net
-          nickname: cala-ci
-          channel: "#calamares"
+          token: ${{ secrets.MATRIX_TOKEN }}
+          room: ${{ secrets.MATRIX_ROOM }}
           message: "FAIL ${{ github.workflow }} in ${{ github.repository }} ${{ steps.pre_build.outputs.message }}"
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/.github/workflows/push.yml b/pkgs/by-name/ca/calamares-nixos-extensions/src/.github/workflows/push.yml
index 02ac936bca6a..96f10294ecc6 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/.github/workflows/push.yml
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/.github/workflows/push.yml
@@ -39,7 +39,7 @@ jobs:
       - name: "prepare env"
         run: |
           sudo apt-get update
-          sudo apt-get -y install git-core
+          sudo apt-get -y install git-core jq
           sudo apt-get -y install \
             build-essential \
             cmake \
@@ -90,9 +90,20 @@ jobs:
         run: make install VERBOSE=1
       - name: "notify: ok"
         if: ${{ success() && github.repository == 'calamares/calamares-extensions' }}
-        run: |
-            curl -s -XPOST -d '{"msgtype":"m.text", "body":"OK ${{ github.workflow }} in ${{ github.repository }} ${{ github.actor }} on ${{ github.event.ref }}\n.. ${{ steps.pre_build.outputs.message }}"}' 'https://matrix.org/_matrix/client/r0/rooms/%21${{ secrets.MATRIX_ROOM }}/send/m.room.message?access_token=${{ secrets.MATRIX_TOKEN }}' > /dev/null
+        uses: ./.github/actions/notify-push
+        with:
+          token: ${{ secrets.MATRIX_TOKEN }}
+          room: ${{ secrets.MATRIX_ROOM }}
+          message: |
+            OK ${{ github.workflow }} in ${{ github.repository }} by ${{ github.actor }} on ${{ github.event.ref }}
+            .. ${{ steps.pre_build.outputs.message }}
       - name: "notify: fail"
         if: ${{ failure() && github.repository == 'calamares/calamares-extensions' }}
-        run: |
-            curl -s -XPOST -d '{"msgtype":"m.text", "body": "FAIL ${{ github.workflow }} in ${{ github.repository }} ${{ github.actor }} on ${{ github.event.ref }}\n.. ${{ steps.pre_build.outputs.message }}\n.. DIFF ${{ github.event.compare }}" }' 'https://matrix.org/_matrix/client/r0/rooms/%21${{ secrets.MATRIX_ROOM }}/send/m.room.message?access_token=${{ secrets.MATRIX_TOKEN }}' > /dev/null
+        uses: ./.github/actions/notify-push
+        with:
+          token: ${{ secrets.MATRIX_TOKEN }}
+          room: ${{ secrets.MATRIX_ROOM }}
+          message: |
+            FAIL ${{ github.workflow }} in ${{ github.repository }} by ${{ github.actor }} on ${{ github.event.ref }}
+              .. ${{ steps.pre_build.outputs.message }}
+              .. ${{ github.event.compare }}
