From: "PerchunPak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] bat-extras.batgrep: disable tests
Date: Wed, 22 Oct 2025 12:54:59 +0000
Message-ID: <454542.patch.46e297cf987e@nixpkgs.nixlore.dev>
In-Reply-To: <454542@nixpkgs.nixlore.dev>
References: <454542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454542/commits/46e297cf987ef4fb1eb3b4eac1f978a4c2b80316
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/bat-extras/modules/batgrep.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/misc/bat-extras/modules/batgrep.nix b/pkgs/tools/misc/bat-extras/modules/batgrep.nix
index 8ce898761c5b..72fc2ee8c076 100644
--- a/pkgs/tools/misc/bat-extras/modules/batgrep.nix
+++ b/pkgs/tools/misc/bat-extras/modules/batgrep.nix
@@ -11,5 +11,8 @@ buildBatExtrasPkg {
     coreutils
     ripgrep
   ];
+  # The tests are broken with the new bat 0.26.0
+  # https://github.com/eth-p/bat-extras/issues/143
+  doCheck = false;
   meta.description = "Quickly search through and highlight files using ripgrep";
 }
