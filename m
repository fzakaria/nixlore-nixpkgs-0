From: "Loic Nageleisen" <loic.nageleisen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ruby: 3.5.0-preview1 -> 4.0.0-preview2
Date: Thu, 27 Nov 2025 14:18:57 +0000
Message-ID: <465621.patch.f638978f5f6e@nixpkgs.nixlore.dev>
In-Reply-To: <465621@nixpkgs.nixlore.dev>
References: <465621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465621/commits/f638978f5f6eb644abc2125422700d64dd12e699
X-GitHub-Login: lloeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ruby 4.0 effectively replaces Ruby 3.5, which stops existing.

See:
- https://www.ruby-lang.org/en/news/2025/11/17/ruby-4-0-0-preview2-released/
- https://github.com/ruby/ruby/commit/6d81969b475262aba251e99b518181bdf7c5a523
- https://github.com/ruby/ruby/commit/c32eb727bdde8b3e840198aaffb049a955d94783
---
 pkgs/development/interpreters/ruby/default.nix | 6 +++---
 pkgs/top-level/aliases.nix                     | 2 ++
 pkgs/top-level/all-packages.nix                | 4 ++--
 3 files changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
index f3f1cb84f685..3a17b754ea9e 100644
--- a/pkgs/development/interpreters/ruby/default.nix
+++ b/pkgs/development/interpreters/ruby/default.nix
@@ -426,9 +426,9 @@ in
     cargoHash = "sha256-5Tp8Kth0yO89/LIcU8K01z6DdZRr8MAA0DPKqDEjIt0=";
   };
 
-  ruby_3_5 = generic {
-    version = rubyVersion "3" "5" "0" "preview1";
-    hash = "sha256-7PCcfrkC6Rza+cxVPNAMypuEiz/A4UKXhQ+asIzdRvA=";
+  ruby_4_0 = generic {
+    version = rubyVersion "4" "0" "0" "preview2";
+    hash = "sha256-CjMw2ucQMC4R9/AyPoMhmrPGUXmEaRoxLGYvMpxRIOE=";
     cargoHash = "sha256-z7NwWc4TaR042hNx0xgRkh/BQEpEJtE53cfrN0qNiE0=";
   };
 
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index cf8236c1b390..7af7375cb198 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1390,8 +1390,10 @@ mapAliases {
   ruby-zoom = throw "'ruby-zoom' has been removed due to lack of maintaince and had not been updated since 2020"; # Added 2025-08-24
   ruby_3_1 = throw "ruby_3_1 has been removed, as it is has reached end‐of‐life upstream"; # Added 2025-10-12
   ruby_3_2 = throw "ruby_3_2 has been removed, as it will reach end‐of‐life upstream during Nixpkgs 25.11’s support cycle"; # Added 2025-10-12
+  ruby_3_5 = throw "ruby_3_5 has been removed, as it is replaced by ruby_4_0"; # Added 2025-11-26
   rubyPackages_3_1 = throw "rubyPackages_3_1 has been removed, as it is has reached end‐of‐life upstream"; # Added 2025-10-12
   rubyPackages_3_2 = throw "rubyPackages_3_2 has been removed, as it will reach end‐of‐life upstream during Nixpkgs 25.11’s support cycle"; # Added 2025-10-12
+  rubyPackages_3_5 = throw "rubyPackages_3_5 has been removed, as it is replaced by rubyPackages_4_0"; # Added 2025-11-26
   rucksack = throw "rucksack was removed due to numerous vulnerabilities in freeimage"; # Added 2025-10-23
   runCommandNoCC = warnAlias "'runCommandNoCC' has been renamed to/replaced by 'runCommand'" runCommand; # Converted to warning 2025-10-28
   runCommandNoCCLocal = warnAlias "'runCommandNoCCLocal' has been renamed to/replaced by 'runCommandLocal'" runCommandLocal; # Converted to warning 2025-10-28
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 128a3eda2082..c187b6ccb26f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5869,7 +5869,7 @@ with pkgs;
     mkRuby
     ruby_3_3
     ruby_3_4
-    ruby_3_5
+    ruby_4_0
     ;
 
   ruby = ruby_3_3;
@@ -5877,7 +5877,7 @@ with pkgs;
 
   rubyPackages_3_3 = recurseIntoAttrs ruby_3_3.gems;
   rubyPackages_3_4 = recurseIntoAttrs ruby_3_4.gems;
-  rubyPackages_3_5 = recurseIntoAttrs ruby_3_5.gems;
+  rubyPackages_4_0 = recurseIntoAttrs ruby_4_0.gems;
 
   inherit (callPackages ../applications/networking/cluster/spark { })
     spark_4_0
