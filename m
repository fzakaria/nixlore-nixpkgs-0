From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fetchdarcs: remove remnant `--partial`
Date: Tue, 02 Dec 2025 15:43:47 +0000
Message-ID: <467172.patch.5f53a024a37f@nixpkgs.nixlore.dev>
In-Reply-To: <467172@nixpkgs.nixlore.dev>
References: <467172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467172/commits/5f53a024a37f6f6a664afdca95cd77508f28f2c6
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchdarcs/builder.sh | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchdarcs/builder.sh b/pkgs/build-support/fetchdarcs/builder.sh
index e1c5d7745d35..8137209686b6 100644
--- a/pkgs/build-support/fetchdarcs/builder.sh
+++ b/pkgs/build-support/fetchdarcs/builder.sh
@@ -1,3 +1,5 @@
+set -u
+
 tagtext=""
 tagflags=""
 # Darcs hashes are sha1 (120 bits, 40-character hex)
@@ -12,7 +14,7 @@ elif test -n "$context"; then
     tagflags="--context=$context"
 fi
 
-echo "Cloning $url $partial ${tagtext} into $out"
+echo "Cloning $url ${tagtext} into $out"
 
 darcs clone --lazy $tagflags "$url" "$out"
 # remove metadata, because it can change
