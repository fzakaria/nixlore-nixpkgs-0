From: "bas" <github.plated100@passmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] cambia: fix build error
Date: Wed, 12 Nov 2025 21:26:17 +0000
Message-ID: <461049.patch.c7905d8ffbc6@nixpkgs.nixlore.dev>
In-Reply-To: <461049@nixpkgs.nixlore.dev>
References: <461049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461049/commits/c7905d8ffbc68de3bb4c3621b93344ae4dff038e
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cambia/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ca/cambia/package.nix b/pkgs/by-name/ca/cambia/package.nix
index 6134050d9e90..3ce48cbbb013 100644
--- a/pkgs/by-name/ca/cambia/package.nix
+++ b/pkgs/by-name/ca/cambia/package.nix
@@ -32,6 +32,11 @@ let
     inherit version;
 
     src = "${src}/web";
+    postPatch = ''
+      substituteInPlace tailwind.config.ts \
+        --replace-fail "import { cambiaTheme } from './cambia-theme'" \
+        "import { cambiaTheme } from './cambia-theme.ts'"
+    '';
     npmDepsHash = "sha256-U+2YfsC4u6rJdeMo2zxWiXGM3061MKCcFl0oZt0ug6o=";
 
     installPhase = ''
