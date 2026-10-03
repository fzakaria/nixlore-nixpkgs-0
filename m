From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ruby-modules/gem-config: add readline-ext
Date: Sat, 03 Oct 2026 18:30:59 +0000
Message-ID: <569920.patch.a7d610c0845b@nixpkgs.nixlore.dev>
In-Reply-To: <569920@nixpkgs.nixlore.dev>
References: <569920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569920/commits/a7d610c0845bc1e9186583a32eb4a06bf69eb133
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is needed because redline-ext references the libreadline library and readline-ext is used by evil-winrm
---
 pkgs/development/ruby-modules/gem-config/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
index 31f930ef1086..ef8aa67d3503 100644
--- a/pkgs/development/ruby-modules/gem-config/default.nix
+++ b/pkgs/development/ruby-modules/gem-config/default.nix
@@ -42,6 +42,7 @@
   xapian,
   gpgme,
   util-linux,
+  readline,
   tzdata,
   icu,
   libffi,
@@ -962,6 +963,10 @@ in
     ];
   };
 
+  readline-ext = attrs: {
+    buildInputs = [ readline ];
+  };
+
   rest-client = attrs: {
     meta.mainProgram = "restclient";
   };
