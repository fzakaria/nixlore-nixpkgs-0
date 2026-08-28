From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] godot/3/mono/update-glue-version.sh: fix leaking temp dirs
Date: Fri, 28 Aug 2026 16:00:58 +0000
Message-ID: <557441.patch.ccaee4821170@nixpkgs.nixlore.dev>
In-Reply-To: <557441@nixpkgs.nixlore.dev>
References: <557441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557441/commits/ccaee4821170c1dfea4ca8527c35ad5734314254
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/godot/3/mono/update-glue-version.sh          | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/godot/3/mono/update-glue-version.sh b/pkgs/development/tools/godot/3/mono/update-glue-version.sh
index ea7680ba1c16..6779b1f6b617 100755
--- a/pkgs/development/tools/godot/3/mono/update-glue-version.sh
+++ b/pkgs/development/tools/godot/3/mono/update-glue-version.sh
@@ -15,14 +15,16 @@ set -e
 gdversion=$1
 
 # Download and extract the official stable 64-bit X11 mono build of Godot.
-gddir="$(mktemp -d)"
-trap 'rm -rf -- "$gddir"' EXIT
+tmpdir="$(mktemp -d)"
+trap 'rm -rf -- "$tmpdir"' EXIT
+gddir="$tmpdir"/gd
+gluedir="$tmpdir"/glue
+mkdir -p "$gddir" "$gludir"
+
 wget -O "$gddir"/Godot_v$gdversion-stable_mono_x11_64.zip "https://downloads.godotengine.org/?version=$gdversion&flavor=stable&slug=mono_x11_64.zip&platform=linux.64"
 unzip "$gddir"/Godot_v$gdversion-stable_mono_x11_64.zip -d "$gddir"
 
 # Generate the mono glue from the official build.
-gluedir="$(mktemp -d)"
-trap 'rm -rf -- "$gluedir"' EXIT
 steam-run "$gddir"/Godot_v$gdversion-stable_mono_x11_64/Godot_v$gdversion-stable_mono_x11.64 --generate-mono-glue "$gluedir"
 
 # Extract the glue version.
