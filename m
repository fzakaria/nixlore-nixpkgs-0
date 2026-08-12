From: "ulic-youthlic" <ulic.youthlic@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oh-my-rime: init at 0-unstable-2026-09-29
Date: Wed, 12 Aug 2026 03:55:30 +0000
Message-ID: <551728.patch.75188441643c@nixpkgs.nixlore.dev>
In-Reply-To: <551728@nixpkgs.nixlore.dev>
References: <551728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551728/commits/75188441643c55eeafecd4892798b3859271616d
X-GitHub-Login: ulic-youthlic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oh/oh-my-rime/package.nix | 58 ++++++++++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/oh/oh-my-rime/package.nix

diff --git a/pkgs/by-name/oh/oh-my-rime/package.nix b/pkgs/by-name/oh/oh-my-rime/package.nix
new file mode 100644
index 000000000000..c0d8fbbe0713
--- /dev/null
+++ b/pkgs/by-name/oh/oh-my-rime/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  unstableGitUpdater,
+}:
+stdenvNoCC.mkDerivation {
+  pname = "oh-my-rime";
+  version = "0-unstable-2026-09-29";
+
+  src = fetchFromGitHub {
+    owner = "Mintimate";
+    repo = "oh-my-rime";
+    rev = "0b1d78474f5c11bdca78593b525bc2186be6c111";
+    hash = "sha256-h2sjPV0+x7LtJIEIKXc9pCfpncWcZNOW9J3h/9cCK1g=";
+  };
+
+  installPhase = # bash
+    ''
+      runHook preInstall
+
+      rm -rf README*.md .git* .ide plum preview .cnb.yml demo.webp LICENSE
+
+      mv default.yaml oh_my_rime_suggested_default.yaml
+
+      mkdir -p $out/share
+      cp -r . $out/share/rime-data
+
+      runHook postInstall
+    '';
+
+  passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Rime configuration template with multiple Chinese input schemas";
+    longDescription = ''
+      Oh My Rime, also known as Mint Input Method, is a ready-to-use
+      configuration template for Rime. It includes full and double pinyin,
+      Terra Pinyin, and Wubi input schemas, along with dictionaries, Lua
+      scripts, and themes.
+
+      The upstream `default.yaml` is included as
+      `oh_my_rime_suggested_default.yaml`. To enable it, add the following to
+      your `default.custom.yaml`:
+
+      ```yaml
+      patch:
+        __include: oh_my_rime_suggested_default:/
+      ```
+    '';
+    homepage = "https://github.com/Mintimate/oh-my-rime";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ ulic-youthlic ];
+  };
+}
