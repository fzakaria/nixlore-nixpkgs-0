From: "mofrim" <mofrim@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] external-editor-revived: init at 1.2.0
Date: Tue, 02 Dec 2025 21:51:43 +0000
Message-ID: <467283.patch.7db13770c99b@nixpkgs.nixlore.dev>
In-Reply-To: <467283@nixpkgs.nixlore.dev>
References: <467283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467283/commits/7db13770c99ba589e2bbaaa6d24a1614e40b6e06
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../native-messaging.json                     |  9 ++++++
 .../ex/external-editor-revived/package.nix    | 32 +++++++++++++++++++
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/ex/external-editor-revived/native-messaging.json
 create mode 100644 pkgs/by-name/ex/external-editor-revived/package.nix

diff --git a/pkgs/by-name/ex/external-editor-revived/native-messaging.json b/pkgs/by-name/ex/external-editor-revived/native-messaging.json
new file mode 100644
index 000000000000..f1a7c6ed0c0d
--- /dev/null
+++ b/pkgs/by-name/ex/external-editor-revived/native-messaging.json
@@ -0,0 +1,9 @@
+{
+  "name": "external_editor_revived",
+  "description": "Edit emails in external editors such as Vim, Neovim, Emacs, etc.",
+  "path": "@OUT@/bin/external-editor-revived",
+  "type": "stdio",
+  "allowed_extensions": [
+    "external-editor-revived@tsundere.moe"
+  ]
+}
diff --git a/pkgs/by-name/ex/external-editor-revived/package.nix b/pkgs/by-name/ex/external-editor-revived/package.nix
new file mode 100644
index 000000000000..0bffe733b87f
--- /dev/null
+++ b/pkgs/by-name/ex/external-editor-revived/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "external-editor-revived";
+  version = "1.2.0";
+
+  src = fetchFromGitHub {
+    owner = "Frederick888";
+    repo = "external-editor-revived";
+    tag = "v${version}";
+    sha256 = "sha256-K5agRpFJ8iqvPnx3IIMTvrkObT/GB962EtdvWf7Eq4w=";
+  };
+
+  cargoHash = "sha256-QYSsdEBNwjpR7lppyOcsc0F8ombBY+dlFRY1GO/D8so=";
+
+  postInstall = ''
+    mkdir -p "$out/lib/mozilla/native-messaging-hosts"
+    substitute '${./native-messaging.json}' "$out/lib/mozilla/native-messaging-hosts/external_editor_revived.json" \
+      --replace-fail "@OUT@" "$out"
+  '';
+
+  meta = with lib; {
+    description = "Native messaging host for the Thunderbird addon allowing to edit mails in external programs";
+    homepage = "https://github.com/Frederick888/external-editor-revived";
+    license = with licenses; [ gpl3Only ];
+    maintainers = with maintainers; [ mofrim ];
+    mainProgram = "external-editor-revived";
+  };
+}
