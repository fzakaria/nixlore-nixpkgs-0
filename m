From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs: fix build on zfs
Date: Sun, 15 Nov 2026 23:11:20 +0000
Message-ID: <588790.patch.63b5547a3b4c@nixpkgs.nixlore.dev>
In-Reply-To: <588790@nixpkgs.nixlore.dev>
References: <588790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588790/commits/63b5547a3b4c47d11c9d5583ab8881c013e054b6
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/nodejs.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
index 8d682600afd0..1a847baff18a 100644
--- a/pkgs/development/web/nodejs/nodejs.nix
+++ b/pkgs/development/web/nodejs/nodejs.nix
@@ -409,6 +409,9 @@ let
               "test-child-process-uid-gid"
               "test-process-euid-egid"
               "test-process-uid-gid"
+              # dont work on zfs
+              "test-fs-readdir-ucs2"
+              "test-fileurltopathbuffer"
             ]
             ++ lib.optional (majorVersion == "22") "test-runner-watch-mode"
             ++ lib.optionals stdenv.hostPlatform.is32bit [
