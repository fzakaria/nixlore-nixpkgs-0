From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] oidentd: patch program to look for config files outside nix store
Date: Mon, 27 Oct 2025 08:27:28 +0000
Message-ID: <456126.patch.bb5da3cc6e56@nixpkgs.nixlore.dev>
In-Reply-To: <456126@nixpkgs.nixlore.dev>
References: <456126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456126/commits/bb5da3cc6e56f5bea3be8edf2816d4ae55422484
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oi/oidentd/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/oi/oidentd/package.nix b/pkgs/by-name/oi/oidentd/package.nix
index 5e394288217a..14aa95f0070a 100644
--- a/pkgs/by-name/oi/oidentd/package.nix
+++ b/pkgs/by-name/oi/oidentd/package.nix
@@ -19,6 +19,16 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-yyvcnabxNkcIMOiZBjvoOm/pEjrGXFt4W4SG5lprkbc=";
   };
 
+  postPatch = ''
+    substituteInPlace src/oidentd.h \
+      --replace-fail \
+        '#define MASQ_MAP${"\t\t"}SYSCONFDIR "/oidentd_masq.conf"' \
+        '#define MASQ_MAP${"\t\t"}"/etc/oidentd/oidentd_masq.conf"' \
+      --replace-fail \
+        '#define CONFFILE${"\t\t"}SYSCONFDIR "/oidentd.conf"' \
+        '#define CONFFILE${"\t\t"}"/etc/oidentd/oidentd.conf"'
+  '';
+
   meta = {
     description = "Configurable Ident protocol server";
     mainProgram = "oidentd";
