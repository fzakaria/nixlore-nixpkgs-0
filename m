From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-prefetch-pijul: fixup invalid JSON
Date: Mon, 24 Nov 2025 13:52:10 +0000
Message-ID: <464584.patch.19203aad98ea@nixpkgs.nixlore.dev>
In-Reply-To: <464584@nixpkgs.nixlore.dev>
References: <464584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464584/commits/19203aad98ea02c4de24029cbab2e5466e84ded8
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

accidentally doubly-quoted string output on change + state
---
 pkgs/build-support/fetchpijul/nix-prefetch-pijul | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/fetchpijul/nix-prefetch-pijul b/pkgs/build-support/fetchpijul/nix-prefetch-pijul
index beffca26d31c..9ac6db078942 100755
--- a/pkgs/build-support/fetchpijul/nix-prefetch-pijul
+++ b/pkgs/build-support/fetchpijul/nix-prefetch-pijul
@@ -123,10 +123,10 @@ cat <<EOF
 	"channel": $(json_escape "$channel"),
 EOF
 if [ -n "$change" ]; then cat <<EOF
-	"change": "$(json_escape "$change")",
+	"change": $(json_escape "$change"),
 EOF
 elif [ -n "$state" ]; then cat <<EOF
-	"state": "$(json_escape "$state")",
+	"state": $(json_escape "$state"),
 EOF
 fi; cat <<EOF
 	"path": "$final_path",
