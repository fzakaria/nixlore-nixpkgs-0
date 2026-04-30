From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] depot-tools: satisfy nixpkgs-vet
Date: Thu, 30 Apr 2026 10:34:31 +0000
Message-ID: <515028.patch.1fffaf33726f@nixpkgs.nixlore.dev>
In-Reply-To: <515028@nixpkgs.nixlore.dev>
References: <515028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515028/commits/1fffaf33726f1d0dd60f0c53bb0d91550d1b9192
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/depot-tools/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/de/depot-tools/package.nix b/pkgs/by-name/de/depot-tools/package.nix
index 03afa7f36e46..7202c26941a8 100644
--- a/pkgs/by-name/de/depot-tools/package.nix
+++ b/pkgs/by-name/de/depot-tools/package.nix
@@ -33,6 +33,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ makeWrapper ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   postPatch = ''
     substituteInPlace gerrit_util.py \
       --replace-fail "import httplib2.socks" "httplib2.socks = None" \
