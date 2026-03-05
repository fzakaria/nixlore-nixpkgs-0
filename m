From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kdePackages.krdp: explicitly track openssl^bin dependency
Date: Thu, 05 Mar 2026 16:00:52 +0000
Message-ID: <496930.patch.a2bf36e4d630@nixpkgs.nixlore.dev>
In-Reply-To: <496930@nixpkgs.nixlore.dev>
References: <496930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496930/commits/a2bf36e4d630c3b506cb2652d3b2830486db69dc
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/plasma/krdp/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/kde/plasma/krdp/default.nix b/pkgs/kde/plasma/krdp/default.nix
index 197f01162a8c..1f477f7f9aea 100644
--- a/pkgs/kde/plasma/krdp/default.nix
+++ b/pkgs/kde/plasma/krdp/default.nix
@@ -24,4 +24,10 @@ mkKdeDerivation {
     freerdp
     pam
   ];
+
+  # Hardcoded as QString, which is UTF-16 so Nix can't pick it up automatically
+  postFixup = ''
+    mkdir -p $out/nix-support
+    echo "${lib.getExe openssl}" > $out/nix-support/depends
+  '';
 }
