From: "Vlad Petrov" <ejiek@tpobeh.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pass-secret-service: fix startup crash on Python 3.14
Date: Tue, 14 Jul 2026 21:30:47 +0000
Message-ID: <541956.patch.ff1feb568eda@nixpkgs.nixlore.dev>
In-Reply-To: <541956@nixpkgs.nixlore.dev>
References: <541956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541956/commits/ff1feb568eda0fb0743b915fc1af3a4af3edda2e
X-GitHub-Login: ejiektpobehuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since Python 3.14, asyncio.get_event_loop() no longer creates an event loop
implicitly, so the service crashes on startup. The fix submitted upstream:
https://github.com/mdellweg/pass_secret_service/pull/44
---
 pkgs/by-name/pa/pass-secret-service/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/pa/pass-secret-service/package.nix b/pkgs/by-name/pa/pass-secret-service/package.nix
index 4f9dd3538b6e..dda92cce0bee 100644
--- a/pkgs/by-name/pa/pass-secret-service/package.nix
+++ b/pkgs/by-name/pa/pass-secret-service/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchFromGitHub,
+  fetchpatch,
   python3,
   dbus,
   gnupg,
@@ -24,6 +25,15 @@ python3.pkgs.buildPythonApplication {
     hash = "sha256-SSmI3HJCUWuwFXCu3Zg66X18POlzp3ADRj7HeE8GRio=";
   };
 
+  patches = [
+    # Fix startup crash on Python 3.14
+    # https://github.com/mdellweg/pass_secret_service/pull/44
+    (fetchpatch {
+      url = "https://github.com/mdellweg/pass_secret_service/commit/b88e7bac743c9037b012149b13ebfdaa279b8a5d.patch";
+      hash = "sha256-BCLPKZ6a8nj1W04YaEmrVtDVFIEgm7yt72hN0YAnWGU=";
+    })
+  ];
+
   # Need to specify session.conf file for tests because it won't be found under
   # /etc/ in check phase.
   postPatch = ''
