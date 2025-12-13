From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchurl: export SSL_CERT_FILE
Date: Sat, 13 Dec 2025 17:37:04 +0000
Message-ID: <470503.patch.d2e1157729a0@nixpkgs.nixlore.dev>
In-Reply-To: <470503@nixpkgs.nixlore.dev>
References: <470503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470503/commits/d2e1157729a08ba7c24df87f4d0c1444c25b7079
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes `fetchurl` when supplied an empty hash.
---
 pkgs/build-support/fetchurl/builder.sh | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/build-support/fetchurl/builder.sh b/pkgs/build-support/fetchurl/builder.sh
index 44ac80737bc0..cdff02460bb9 100644
--- a/pkgs/build-support/fetchurl/builder.sh
+++ b/pkgs/build-support/fetchurl/builder.sh
@@ -1,6 +1,9 @@
 source "$NIX_ATTRS_SH_FILE"
 source $mirrorsFile
 
+# Export SSL_CERT_FILE so curl can see it
+export SSL_CERT_FILE="$SSL_CERT_FILE"
+
 curlVersion=$(curl -V | head -1 | cut -d' ' -f2)
 
 # Curl flags to handle redirects, not use EPSV, handle cookies for
