From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dawarich: fix reproducibility
Date: Mon, 30 Nov 2026 20:09:41 +0000
Message-ID: <595768.patch.33a753b687a1@nixpkgs.nixlore.dev>
In-Reply-To: <595768@nixpkgs.nixlore.dev>
References: <595768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595768/commits/33a753b687a14d9dda23fed673590b2176e8408d
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sprocket generates a manifest with many timestamps, and applies
timestamps to its gzip files. This commit adds a patch that removes both
of those things, and so the package is reproducible now.
---
 .../da/dawarich/0002-reproducible-assets.diff | 28 +++++++++++++++++++
 pkgs/by-name/da/dawarich/package.nix          |  6 ++++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/da/dawarich/0002-reproducible-assets.diff

diff --git a/pkgs/by-name/da/dawarich/0002-reproducible-assets.diff b/pkgs/by-name/da/dawarich/0002-reproducible-assets.diff
new file mode 100644
index 000000000000..9f9d4b478930
--- /dev/null
+++ b/pkgs/by-name/da/dawarich/0002-reproducible-assets.diff
@@ -0,0 +1,28 @@
+diff --git a/config/initializers/sprockets.rb b/config/initializers/sprockets.rb
+new file mode 100644
+index 000000000..d5ebdad8d
+--- /dev/null
++++ b/config/initializers/sprockets.rb
+@@ -0,0 +1,22 @@
++# frozen_string_literal: true
++module SprocketsManifestExt
++  def save
++    zero_time = Time.at(0).utc
++    @data["files"].each do |(_path, asset)|
++      asset["mtime"] = zero_time
++    end
++
++    super
++  end
++
++  Sprockets::Manifest.prepend self
++end
++
++module SprocketsGzipExt
++  def compress(file, _target)
++    archiver.call(file, source, 0)
++    nil
++  end
++
++  Sprockets::Utils::Gzip.prepend self
++end
diff --git a/pkgs/by-name/da/dawarich/package.nix b/pkgs/by-name/da/dawarich/package.nix
index cb83cc76c4d4..abbab2bc35a1 100644
--- a/pkgs/by-name/da/dawarich/package.nix
+++ b/pkgs/by-name/da/dawarich/package.nix
@@ -48,6 +48,12 @@ stdenv.mkDerivation (finalAttrs: {
     '';
   };
 
+  patches = [
+    # Inspired by https://island94.org/2025/08/building-deterministic-reproducible-assets-with-sprockets
+    # TODO: remove SprocketsGzipExt when dawarich is using sprockets 4.3.0+
+    ./0002-reproducible-assets.diff
+  ];
+
   postPatch = ''
     # move import directory to a more convenient place, otherwise its behind systemd private tmp
     substituteInPlace ./app/services/imports/watcher.rb \
