From: "Rafael Irgolic" <hello@irgolic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] liblinphone: use cacert bundle instead of vendored CA bundle
Date: Fri, 23 Oct 2026 11:37:27 +0000
Message-ID: <577802.patch.874cd910fc35@nixpkgs.nixlore.dev>
In-Reply-To: <577802@nixpkgs.nixlore.dev>
References: <577802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577802/commits/874cd910fc35cceb9038dcbbb704befdb0b0393f
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Fable 5.1)
Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../instant-messengers/linphone/liblinphone/default.nix        | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/networking/instant-messengers/linphone/liblinphone/default.nix b/pkgs/applications/networking/instant-messengers/linphone/liblinphone/default.nix
index 0a3c4b5a33a4..1eeeec8eee5b 100644
--- a/pkgs/applications/networking/instant-messengers/linphone/liblinphone/default.nix
+++ b/pkgs/applications/networking/instant-messengers/linphone/liblinphone/default.nix
@@ -3,6 +3,7 @@
   bc-soci,
   belcard,
   belle-sip,
+  cacert,
   doxygen,
   jsoncpp,
   libxml2,
@@ -73,6 +74,8 @@ mkLinphoneDerivation {
   postInstall = ''
     mkdir -p $out/share/belr/grammars
     ln -s ${belcard}/share/belr/grammars/* $out/share/belr/grammars/
+    rm $out/share/linphone/rootca.pem
+    ln -s ${cacert}/etc/ssl/certs/ca-bundle.crt $out/share/linphone/rootca.pem
   '';
 
   meta = {
