From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] gnomeExtensions.drop-downterminal: fix GIRepository `prepend_search_path` call
Date: Sat, 15 Nov 2025 01:31:46 +0000
Message-ID: <461784.patch.7b76aa14bc57@nixpkgs.nixlore.dev>
In-Reply-To: <461784@nixpkgs.nixlore.dev>
References: <461784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461784/commits/7b76aa14bc571e3bec40025c146eefb14b800bae
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gnome/extensions/drop-down-terminal/fix_vte_and_gjs.patch | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/gnome/extensions/drop-down-terminal/fix_vte_and_gjs.patch b/pkgs/desktops/gnome/extensions/drop-down-terminal/fix_vte_and_gjs.patch
index 3544c91ee895..cb7a36286ae9 100644
--- a/pkgs/desktops/gnome/extensions/drop-down-terminal/fix_vte_and_gjs.patch
+++ b/pkgs/desktops/gnome/extensions/drop-down-terminal/fix_vte_and_gjs.patch
@@ -4,7 +4,7 @@
  
  // Author: Stéphane Démurget <stephane.demurget@free.fr>
  
-+imports.gi.GIRepository.Repository.prepend_search_path('@vte@/lib/girepository-1.0')
++imports.gi.GIRepository.Repository.dup_default().prepend_search_path('@vte@/lib/girepository-1.0')
 +
  const Lang = imports.lang;
  const Gettext = imports.gettext.domain("drop-down-terminal");
@@ -25,7 +25,7 @@
  
  // Author: Stéphane Démurget <stephane.demurget@free.fr>
 +
-+imports.gi.GIRepository.Repository.prepend_search_path('@vte@/lib/girepository-1.0')
++imports.gi.GIRepository.Repository.dup_default().prepend_search_path('@vte@/lib/girepository-1.0')
 +
  const Lang = imports.lang;
  
