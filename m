From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] keeweb: mark insecure due to EOL electron
Date: Wed, 02 Sep 2026 20:26:40 +0000
Message-ID: <559276.patch.900edfbfe123@nixpkgs.nixlore.dev>
In-Reply-To: <559276@nixpkgs.nixlore.dev>
References: <559276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559276/commits/900edfbfe123534eaae654312ef6cf6938e2fbe4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 846d50377cca4acc94a1ad9e8ee5a7b0cdbdf518)
---
 pkgs/by-name/ke/keeweb/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ke/keeweb/package.nix b/pkgs/by-name/ke/keeweb/package.nix
index 50229cc3c924..27434febd008 100644
--- a/pkgs/by-name/ke/keeweb/package.nix
+++ b/pkgs/by-name/ke/keeweb/package.nix
@@ -80,6 +80,9 @@ let
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ sikmir ];
     platforms = builtins.attrNames srcs;
+    knownVulnerabilities = [
+      "Uses Electron 12, EOL on November 16 2012. Has many known CVEs"
+    ];
   };
 in
 if stdenv.hostPlatform.isDarwin then
