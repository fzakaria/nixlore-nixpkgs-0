From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.tmon: move env variables into env for structuredAttrs
Date: Mon, 23 Mar 2026 11:58:27 +0000
Message-ID: <502562.patch.70f102930a16@nixpkgs.nixlore.dev>
In-Reply-To: <502562@nixpkgs.nixlore.dev>
References: <502562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502562/commits/70f102930a165736e046e705b05fec02049a6fc8
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/tmon/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/tmon/default.nix b/pkgs/os-specific/linux/tmon/default.nix
index 3b306b193f80..1a299ad50669 100644
--- a/pkgs/os-specific/linux/tmon/default.nix
+++ b/pkgs/os-specific/linux/tmon/default.nix
@@ -23,7 +23,8 @@ stdenv.mkDerivation {
     "INSTALL_ROOT=\"$(out)\""
     "BINDIR=bin"
   ];
-  NIX_CFLAGS_LINK = "-lgcc_s";
+
+  env.NIX_CFLAGS_LINK = "-lgcc_s";
 
   enableParallelBuilding = true;
 
