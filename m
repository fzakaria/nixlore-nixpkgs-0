From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bundlerApp: set strictDeps = true
Date: Thu, 09 Jul 2026 17:43:19 +0000
Message-ID: <540069.patch.6b7ce5124480@nixpkgs.nixlore.dev>
In-Reply-To: <540069@nixpkgs.nixlore.dev>
References: <540069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540069/commits/6b7ce5124480002df7e1670978d2f7b5c367ce9b
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ruby-modules/bundler-app/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/ruby-modules/bundler-app/default.nix b/pkgs/development/ruby-modules/bundler-app/default.nix
index f3aa66cae7c1..c271a451edc1 100644
--- a/pkgs/development/ruby-modules/bundler-app/default.nix
+++ b/pkgs/development/ruby-modules/bundler-app/default.nix
@@ -61,6 +61,8 @@ let
 
       nativeBuildInputs = nativeBuildInputs ++ lib.optionals (scripts != [ ]) [ makeWrapper ];
 
+      strictDeps = true;
+
       meta = {
         mainProgram = pname;
         inherit (ruby.meta) platforms;
