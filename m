From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] system-sendmail: enable `strictDeps` and `__structuredAttrs`
Date: Thu, 13 Aug 2026 01:08:26 +0000
Message-ID: <552078.patch.2d699c25066d@nixpkgs.nixlore.dev>
In-Reply-To: <552078@nixpkgs.nixlore.dev>
References: <552078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552078/commits/2d699c25066d3604c189056a53fe550054caf5cf
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mail/system-sendmail/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/mail/system-sendmail/default.nix b/pkgs/servers/mail/system-sendmail/default.nix
index 9efdb99b0156..e1ed10e5690b 100644
--- a/pkgs/servers/mail/system-sendmail/default.nix
+++ b/pkgs/servers/mail/system-sendmail/default.nix
@@ -9,6 +9,9 @@ stdenv.mkDerivation {
 
   src = ./sendmail.c;
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   dontUnpack = true;
 
   buildPhase = ''
