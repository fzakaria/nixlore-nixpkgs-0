From: "LuckShiba" <luckshiba@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] dsearch: rename to dux-search, 1.6.0 -> 2.0.0
Date: Wed, 21 Oct 2026 14:49:14 +0000
Message-ID: <576876.patch.868c33837eb4@nixpkgs.nixlore.dev>
In-Reply-To: <576876@nixpkgs.nixlore.dev>
References: <576876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576876/commits/868c33837eb4f6b9522a0cb6f673286972f43d56
X-GitHub-Login: LuckShiba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ds/dsearch/package.nix    | 54 -------------------------
 pkgs/by-name/du/dux-search/package.nix | 56 ++++++++++++++++++++++++++
 pkgs/top-level/aliases.nix             |  1 +
 3 files changed, 57 insertions(+), 54 deletions(-)
 delete mode 100644 pkgs/by-name/ds/dsearch/package.nix
 create mode 100644 pkgs/by-name/du/dux-search/package.nix

diff --git a/pkgs/by-name/ds/dsearch/package.nix b/pkgs/by-name/ds/dsearch/package.nix
deleted file mode 100644
index 7342d48e79d5..000000000000
--- a/pkgs/by-name/ds/dsearch/package.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  installShellFiles,
-  nix-update-script,
-}:
-
-buildGoModule (finalAttrs: {
-  pname = "dsearch";
-  version = "1.6.0";
-
-  src = fetchFromGitHub {
-    owner = "AvengeMedia";
-    repo = "danksearch";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-C9mVxnPCaA6mtz8H5GwMfBjOdhLRmXrpzcDc7z99iOo=";
-  };
-
-  vendorHash = "sha256-MkRBJPsHHgH2z/hTt8Z6SM/+KNQ8PuipBALW8qbJldE=";
-
-  ldflags = [
-    "-w"
-    "-s"
-    "-X main.Version=${finalAttrs.version}"
-  ];
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  postInstall = ''
-    install -Dm744 ./assets/dsearch.service $out/lib/systemd/user/dsearch.service
-    substituteInPlace $out/lib/systemd/user/dsearch.service \
-      --replace-fail /usr/local/bin/dsearch $out/bin/dsearch
-
-    installShellCompletion --cmd dsearch \
-      --bash <($out/bin/dsearch completion bash) \
-      --fish <($out/bin/dsearch completion fish) \
-      --zsh <($out/bin/dsearch completion zsh)
-  '';
-
-  passthru = {
-    updateScript = nix-update-script { };
-  };
-
-  meta = {
-    description = "Fast, configurable filesystem search with fuzzy matching";
-    homepage = "https://github.com/AvengeMedia/danksearch";
-    changelog = "https://github.com/AvengeMedia/danksearch/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.mit;
-    teams = [ lib.teams.duxlabs ];
-    mainProgram = "dsearch";
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/by-name/du/dux-search/package.nix b/pkgs/by-name/du/dux-search/package.nix
new file mode 100644
index 000000000000..49cc7c233584
--- /dev/null
+++ b/pkgs/by-name/du/dux-search/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "dux-search";
+  version = "2.0.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "duxlabs-dev";
+    repo = "dux-search";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-GOnNob/tex//NBchfVXAjzk9Gw4K+GxyVmZBZqx0nLA=";
+  };
+
+  vendorHash = "sha256-MkRBJPsHHgH2z/hTt8Z6SM/+KNQ8PuipBALW8qbJldE=";
+
+  ldflags = [
+    "-w"
+    "-s"
+    "-X main.Version=${finalAttrs.version}"
+  ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = ''
+    install -Dm744 ./assets/dsearch.service $out/lib/systemd/user/dsearch.service
+    substituteInPlace $out/lib/systemd/user/dsearch.service \
+      --replace-fail /usr/local/bin/dsearch $out/bin/dsearch
+
+    installShellCompletion --cmd dsearch \
+      --bash <($out/bin/dsearch completion bash) \
+      --fish <($out/bin/dsearch completion fish) \
+      --zsh <($out/bin/dsearch completion zsh)
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Fast, configurable filesystem search with fuzzy matching";
+    homepage = "https://github.com/duxlabs-dev/dux-search";
+    changelog = "https://github.com/duxlabs-dev/dux-search/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    teams = [ lib.teams.duxlabs ];
+    mainProgram = "dsearch";
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index d2ce11205f2f..c1332380810d 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -759,6 +759,7 @@ mapAliases {
   dragmap = throw "'dragmap' doesn't build with latest glibc anymore and upstream repo is archived"; # Added 2026-09-03
   drone-runner-exec = throw "'drone-runner-exec' has been removed as it was deprecated and archived upstream."; # Added 2026-07-20
   dsd = throw "dsd has been removed, as it was broken and lack of upstream maintenance"; # Added 2025-08-25
+  dsearch = warnAlias "'dsearch' has been renamed to 'dux-search'" dux-search; # Added 2026-10-20
   dtv-scan-tables_linuxtv = throw "'dtv-scan-tables_linuxtv' has been renamed to/replaced by 'dtv-scan-tables'"; # Converted to throw 2025-10-27
   dtv-scan-tables_tvheadend = throw "'dtv-scan-tables_tvheadend' has been renamed to/replaced by 'dtv-scan-tables'"; # Converted to throw 2025-10-27
   du-dust = throw "'du-dust' has been renamed to/replaced by 'dust'"; # Converted to throw 2025-10-27
