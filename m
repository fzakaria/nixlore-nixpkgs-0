From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] godot/update.sh: redirect fetch output to stderr
Date: Thu, 16 Oct 2025 12:08:18 +0000
Message-ID: <452569.patch.786f07652f03@nixpkgs.nixlore.dev>
In-Reply-To: <452569@nixpkgs.nixlore.dev>
References: <452569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452569/commits/786f07652f0333d1b4df3784ee5046198c264d76
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f95dfedb98b7879f259b24096e02d7f72c57e9c3)
---
 pkgs/development/tools/godot/update.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/godot/update.sh b/pkgs/development/tools/godot/update.sh
index 1cf654b70d87..ac2606c39c12 100755
--- a/pkgs/development/tools/godot/update.sh
+++ b/pkgs/development/tools/godot/update.sh
@@ -14,7 +14,7 @@ nix-update "$attr".godot \
 [[ $(nix eval --raw -f. "$attr".godot) != "$prev_version" ]] || exit 0
 
 fetch_deps=$(nix build -f. "$attr".godot-mono.fetch-deps --print-out-paths --no-link)
-"$fetch_deps"
+"$fetch_deps" >&2
 
 update-source-version "$attr".godot.export-templates-bin --ignore-same-version --file="$file"
 update-source-version "$attr".godot-mono.export-templates-bin --ignore-same-version --file="$file"
