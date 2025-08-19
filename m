From: "Jade Lovelace" <software@lfcode.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tree-grepper: init at 2.5.0-unstable-2025-08-18
Date: Tue, 19 Aug 2025 22:26:18 +0000
Message-ID: <435115.patch.9eb12645a8d0@nixpkgs.nixlore.dev>
In-Reply-To: <435115@nixpkgs.nixlore.dev>
References: <435115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435115/commits/9eb12645a8d073bdf1f7875a928ea8a6d6e97104
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-grepper/package.nix | 38 ++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/tr/tree-grepper/package.nix

diff --git a/pkgs/by-name/tr/tree-grepper/package.nix b/pkgs/by-name/tr/tree-grepper/package.nix
new file mode 100644
index 000000000000..e14699a7e681
--- /dev/null
+++ b/pkgs/by-name/tr/tree-grepper/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  tree-sitter,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage {
+  pname = "tree-grepper";
+  # no releases since 2022 but active development:
+  # https://github.com/BrianHicks/tree-grepper/issues/688
+  version = "2.5.0-unstable-2025-08-18";
+
+  src = fetchFromGitHub {
+    owner = "BrianHicks";
+    repo = "tree-grepper";
+    rev = "c05ae50bd96e131569f1020c60219720dd8fe29c";
+    hash = "sha256-UTkOzyM78Fawf0PtzBTrTH4yveb4Fy4HMSdm6dVuJjI=";
+  };
+
+  # HACK: There's not dynamic loading support so we have to just build the
+  # grammars in. Someone should fix this upstream.
+  # https://github.com/BrianHicks/tree-grepper/issues/88
+  preBuild = ''
+    ln -sf ${tree-sitter.grammars} vendor
+  '';
+
+  cargoHash = "sha256-Y1fzMQUsQZsfAk+Lmdmgax7xvg94DC+Rf8YK1yCSaaw=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "tree-sitter based AST search tool";
+    maintainers = with lib.maintainers; [ lf- ];
+    license = lib.licenses.hl2_1;
+    platforms = lib.platforms.unix;
+  };
+}
