From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/55] python3Packages.llm: use cacert setup hook
Date: Mon, 02 Nov 2026 06:20:21 +0000
Message-ID: <582104.patch.8bb1c5e80758@nixpkgs.nixlore.dev>
In-Reply-To: <582104@nixpkgs.nixlore.dev>
References: <582104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582104/commits/8bb1c5e80758a8351fa7effc5e9f8a47c3e161f5
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/llm/mk-plugin-test.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/llm/mk-plugin-test.nix b/pkgs/development/python-modules/llm/mk-plugin-test.nix
index 01a53ab28348..432c1fc8e8c5 100644
--- a/pkgs/development/python-modules/llm/mk-plugin-test.nix
+++ b/pkgs/development/python-modules/llm/mk-plugin-test.nix
@@ -15,11 +15,11 @@ in
 runCommand "${plugin.pname}-test"
   {
     nativeBuildInputs = [
+      cacert
       venv
       writableTmpDirAsHomeHook
       yq
     ];
-    env.SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
   }
   ''
     llm plugins | yq --exit-status 'any(.name == "${plugin.pname}")'
