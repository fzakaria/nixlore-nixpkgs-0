From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] gnomeExtensions.vitals: fix GIRepository `prepend_search_path` call
Date: Sat, 15 Nov 2025 01:31:44 +0000
Message-ID: <461784.patch.50ac60d0f696@nixpkgs.nixlore.dev>
In-Reply-To: <461784@nixpkgs.nixlore.dev>
References: <461784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461784/commits/50ac60d0f696ce4da37939a69c5cf7aa8fa18d1b
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../extensionOverridesPatches/vitals_at_corecoding.com.patch    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/gnome/extensions/extensionOverridesPatches/vitals_at_corecoding.com.patch b/pkgs/desktops/gnome/extensions/extensionOverridesPatches/vitals_at_corecoding.com.patch
index 96f763d04312..c2b96d76a0f2 100644
--- a/pkgs/desktops/gnome/extensions/extensionOverridesPatches/vitals_at_corecoding.com.patch
+++ b/pkgs/desktops/gnome/extensions/extensionOverridesPatches/vitals_at_corecoding.com.patch
@@ -6,7 +6,7 @@ index 39d175a..9815b77 100644
  import { gettext as _ } from 'resource:///org/gnome/shell/extensions/extension.js';
  import NM from 'gi://NM';
 
-+imports.gi.GIRepository.Repository.prepend_search_path('@gtop_path@');
++imports.gi.GIRepository.Repository.dup_default().prepend_search_path('@gtop_path@');
 +
  let GTop, hasGTop = true;
  try {
