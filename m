From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dub-to-nix: set pname, version
Date: Thu, 05 Feb 2026 16:48:13 +0000
Message-ID: <487342.patch.4a57974db809@nixpkgs.nixlore.dev>
In-Reply-To: <487342@nixpkgs.nixlore.dev>
References: <487342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487342/commits/4a57974db809e8bef6550c8e8b6fafd743d8b18c
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In an effort to set pname + version for all packages

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/build-support/dlang/dub-to-nix/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/dlang/dub-to-nix/default.nix b/pkgs/build-support/dlang/dub-to-nix/default.nix
index 87db7eed0933..ca947e7f6050 100644
--- a/pkgs/build-support/dlang/dub-to-nix/default.nix
+++ b/pkgs/build-support/dlang/dub-to-nix/default.nix
@@ -15,6 +15,8 @@ let
 in
 runCommand "dub-to-nix"
   {
+    pname = "dub-to-nix";
+    version = lib.trivial.version;
     nativeBuildInputs = [ makeWrapper ];
     buildInputs = [ python3 ];
   }
