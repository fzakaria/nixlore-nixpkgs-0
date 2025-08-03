From: "Adriaan de Groot" <groot@kde.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] CI: try to use (shared) Calamares notification action
Date: Sun, 03 Aug 2025 13:23:02 +0000
Message-ID: <430636.patch.b3ba53afd039@nixpkgs.nixlore.dev>
In-Reply-To: <430636@nixpkgs.nixlore.dev>
References: <430636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430636/commits/b3ba53afd039872e8e0549b27ed9b365240e4ec3
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../calamares-nixos-extensions/src/.github/workflows/push.yml | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/.github/workflows/push.yml b/pkgs/by-name/ca/calamares-nixos-extensions/src/.github/workflows/push.yml
index 96f10294ecc6..98379de3df28 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/.github/workflows/push.yml
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/.github/workflows/push.yml
@@ -90,7 +90,7 @@ jobs:
         run: make install VERBOSE=1
       - name: "notify: ok"
         if: ${{ success() && github.repository == 'calamares/calamares-extensions' }}
-        uses: ./.github/actions/notify-push
+        uses: calamares/action-matrix-notify
         with:
           token: ${{ secrets.MATRIX_TOKEN }}
           room: ${{ secrets.MATRIX_ROOM }}
@@ -99,7 +99,7 @@ jobs:
             .. ${{ steps.pre_build.outputs.message }}
       - name: "notify: fail"
         if: ${{ failure() && github.repository == 'calamares/calamares-extensions' }}
-        uses: ./.github/actions/notify-push
+        uses: calamares/action-matrix-notify
         with:
           token: ${{ secrets.MATRIX_TOKEN }}
           room: ${{ secrets.MATRIX_ROOM }}
