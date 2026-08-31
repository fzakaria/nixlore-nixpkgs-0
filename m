From: "so1omon563" <43015107+so1omon563@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plex-tui: init at 0.17.29
Date: Mon, 31 Aug 2026 22:26:49 +0000
Message-ID: <558599.patch.b815aec428d9@nixpkgs.nixlore.dev>
In-Reply-To: <558599@nixpkgs.nixlore.dev>
References: <558599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558599/commits/b815aec428d95b3180fa94a658d0b222fbd65250
X-GitHub-Login: so1omon563
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-5)
---
 maintainers/maintainer-list.nix      |  5 +++
 pkgs/by-name/pl/plex-tui/package.nix | 51 ++++++++++++++++++++++++++++
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/pl/plex-tui/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 9cee35d8bc0f..500a2ef72452 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -27096,6 +27096,11 @@
     githubId = 1437166;
     name = "Xia Bin";
   };
+  so1omon563 = {
+    github = "so1omon563";
+    githubId = 43015107;
+    name = "Jedidiah Foster";
+  };
   sochotnicky = {
     email = "stanislav+github@ochotnicky.com";
     github = "sochotnicky";
diff --git a/pkgs/by-name/pl/plex-tui/package.nix b/pkgs/by-name/pl/plex-tui/package.nix
new file mode 100644
index 000000000000..de078144649c
--- /dev/null
+++ b/pkgs/by-name/pl/plex-tui/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  fetchFromGitHub,
+  makeWrapper,
+  mpv,
+  python3Packages,
+  versionCheckHook,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "plex-tui";
+  version = "0.17.29";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "so1omon563";
+    repo = "plex-tui";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-J0DqZ0SoPep2MUkm/JnKkxjdteZwZJXWnvGMYeNYh/E=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  build-system = [ python3Packages.hatchling ];
+
+  dependencies = with python3Packages; [
+    pillow
+    platformdirs
+    plexapi
+    textual
+  ];
+
+  nativeCheckInputs = [ versionCheckHook ];
+
+  pythonImportsCheck = [ "plextui" ];
+
+  postFixup = ''
+    wrapProgram $out/bin/plex-tui \
+      --prefix PATH : ${lib.makeBinPath [ mpv ]}
+  '';
+
+  meta = {
+    description = "Terminal UI for browsing and playing media from Plex";
+    homepage = "https://github.com/so1omon563/plex-tui";
+    changelog = "https://github.com/so1omon563/plex-tui/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ so1omon563 ];
+    mainProgram = "plex-tui";
+  };
+})
