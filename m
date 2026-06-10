From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.httpx: only unset $SSL_CERT_FILE if path doesn't exist
Date: Wed, 10 Jun 2026 20:19:02 +0000
Message-ID: <530503.patch.1691b9e047c6@nixpkgs.nixlore.dev>
In-Reply-To: <530503@nixpkgs.nixlore.dev>
References: <530503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530503/commits/1691b9e047c61f725377168894abe3af20a7fdc9
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/httpx/setup-hook.sh | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/httpx/setup-hook.sh b/pkgs/development/python-modules/httpx/setup-hook.sh
index 7e9ced07b69c..fe567877ef1a 100644
--- a/pkgs/development/python-modules/httpx/setup-hook.sh
+++ b/pkgs/development/python-modules/httpx/setup-hook.sh
@@ -1,5 +1,7 @@
 httpxSslCertFileUnset() {
+  if [ ! -e "${SSL_CERT_FILE-}" ]; then
     unset SSL_CERT_FILE
+  fi
 }
 
 postHooks+=(httpxSslCertFileUnset)
