From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] lib.toBaseDigits: avoid reversing list
Date: Thu, 21 May 2026 19:07:42 +0000
Message-ID: <522759.patch.1f83c2cc226b@nixpkgs.nixlore.dev>
In-Reply-To: <522759@nixpkgs.nixlore.dev>
References: <522759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522759/commits/1f83c2cc226b4f96e36d42c4a5341fe1fd155e60
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/trivial.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/trivial.nix b/lib/trivial.nix
index a13f45b7a22c..b3c1edcfcb90 100644
--- a/lib/trivial.nix
+++ b/lib/trivial.nix
@@ -1327,11 +1327,11 @@ in
             r = i - ((i / base) * base);
             q = (i - r) / base;
           in
-          [ r ] ++ go q;
+          go q ++ [ r ];
     in
     assert (isInt base);
     assert (isInt i);
     assert (base >= 2);
     assert (i >= 0);
-    lib.reverseList (go i);
+    go i;
 }
