From: "Slava Gorbunov" <slava@fizlesh.org.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Use the same CPP flags as ghc-9.12
Date: Mon, 27 Oct 2025 17:44:06 +0000
Message-ID: <456260.patch.44f1db823f47@nixpkgs.nixlore.dev>
In-Reply-To: <456260@nixpkgs.nixlore.dev>
References: <456260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456260/commits/44f1db823f47d3e408e284458c4252a1e0dffdf7
X-GitHub-Login: sgrb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ghc/common-hadrian.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
index 4bd05012e7f9..62691f861584 100644
--- a/pkgs/development/compilers/ghc/common-hadrian.nix
+++ b/pkgs/development/compilers/ghc/common-hadrian.nix
@@ -863,7 +863,7 @@ stdenv.mkDerivation (
       ghc-settings-edit "$settingsFile" \
         "JavaScript CPP command" "${toolPath "cc" installCC}"
       ghc-settings-edit "$settingsFile" \
-        "JavaScript CPP flags" "-E"
+        "JavaScript CPP flags" "-E -CC -Wno-unicode -nostdinc"
     ''
     + ''
 
