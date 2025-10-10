From: "Noa Virellia" <cmiki@amono.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] p7zip: add setup hook for crx files
Date: Fri, 10 Oct 2025 05:34:07 +0000
Message-ID: <450560.patch.d4bda027f277@nixpkgs.nixlore.dev>
In-Reply-To: <450560@nixpkgs.nixlore.dev>
References: <450560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450560/commits/d4bda027f277415c9aaf4ee7b6a745de1048d9c0
X-GitHub-Login: pelikanade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/archivers/p7zip/setup-hook.sh | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/archivers/p7zip/setup-hook.sh b/pkgs/tools/archivers/p7zip/setup-hook.sh
index 4dc88f07c0bd..3c44c29607b1 100644
--- a/pkgs/tools/archivers/p7zip/setup-hook.sh
+++ b/pkgs/tools/archivers/p7zip/setup-hook.sh
@@ -1,5 +1,9 @@
-unpackCmdHooks+=(_try7zip)
+unpackCmdHooks+=(_try7zip _tryCrx)
 _try7zip() {
     if ! [[ "$curSrc" =~ \.7z$ ]]; then return 1; fi
     7z x "$curSrc"
 }
+_tryCrx(){
+    if ! [[ "$curSrc" =~ \.crx$ ]]; then return 1; fi
+    7z x "$curSrc"
+}
