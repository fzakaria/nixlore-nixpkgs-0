From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rubyPackages.rugged: fix reproducibility and reduce closure size
Date: Mon, 30 Nov 2026 13:53:45 +0000
Message-ID: <595573.patch.2f2dd67364e8@nixpkgs.nixlore.dev>
In-Reply-To: <595573@nixpkgs.nixlore.dev>
References: <595573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595573/commits/2f2dd67364e89438f1c5bd1974c34607fa558bd5
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ruby-modules/gem-config/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
index 8c074b0f64c0..88b713d30a7a 100644
--- a/pkgs/development/ruby-modules/gem-config/default.nix
+++ b/pkgs/development/ruby-modules/gem-config/default.nix
@@ -1092,6 +1092,11 @@ in
     ];
     dontUseCmakeConfigure = true;
     buildFlags = [ "--with-ssh" ];
+    # fix reproducibility and reduce closure size:
+    # the build directory of the vendored libgit2 contains (unreproducible) logs and other junk
+    postInstall = ''
+      rm -r $out/lib/ruby/gems/*/gems/rugged-*/vendor/libgit2/build
+    '';
   };
 
   rbtrace =
