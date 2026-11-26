From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] system-sendmail: enable strictDeps, structuredAttrs
Date: Thu, 26 Nov 2026 09:57:28 +0000
Message-ID: <593528.patch.3655212dcdca@nixpkgs.nixlore.dev>
In-Reply-To: <593528@nixpkgs.nixlore.dev>
References: <593528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593528/commits/3655212dcdca161d69f31b86be820fe9b444e1f3
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mail/system-sendmail/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/mail/system-sendmail/default.nix b/pkgs/servers/mail/system-sendmail/default.nix
index b2e72bf547d3..6f4a10ca9475 100644
--- a/pkgs/servers/mail/system-sendmail/default.nix
+++ b/pkgs/servers/mail/system-sendmail/default.nix
@@ -36,6 +36,9 @@ stdenv.mkDerivation {
     chmod +x $out/bin/sendmail
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   meta = {
     description = ''
       A sendmail wrapper that calls the system sendmail. Do not install as system-wide sendmail!
