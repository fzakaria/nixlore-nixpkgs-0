From: "Finn Loske" <finn@finnloske.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blogr-cli: init at 0.5.1
Date: Sun, 25 Oct 2026 23:19:41 +0000
Message-ID: <579013.patch.c6bc7fd06d61@nixpkgs.nixlore.dev>
In-Reply-To: <579013@nixpkgs.nixlore.dev>
References: <579013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579013/commits/c6bc7fd06d619accb2b320739c12c7c3de42f9a4
X-GitHub-Login: benular
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix       |  6 +++++
 pkgs/by-name/bl/blogr-cli/package.nix | 33 +++++++++++++++++++++++++++
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/bl/blogr-cli/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 121761a42cd8..b893213f879a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9828,6 +9828,12 @@
     githubId = 5918766;
     name = "Franz Thoma";
   };
+  fnl = {
+    name = "Finn Loske";
+    email = "nixos@finnloske.de";
+    github = "benular";
+    githubId = "136812920";
+  };
   fnune = {
     email = "fausto.nunez@mailbox.org";
     github = "fnune";
diff --git a/pkgs/by-name/bl/blogr-cli/package.nix b/pkgs/by-name/bl/blogr-cli/package.nix
new file mode 100644
index 000000000000..9b14589f7441
--- /dev/null
+++ b/pkgs/by-name/bl/blogr-cli/package.nix
@@ -0,0 +1,33 @@
+# blogr.nix
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  openssl,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "blogr-cli";
+  version = "0.5.1";
+
+  src = fetchFromGitHub {
+    owner = "bahdotsh";
+    repo = "blogr";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-rK1+LkAqti7VfJRKmvDxDtiAHOnnzrDowPDNxF4azDs=";
+  };
+
+  cargoHash = "sha256-qRjObQBrJNXCOSQC6nlrxeRQiWbjQ297accEHgCuRLI=";
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ openssl ];
+
+  meta = {
+    description = "Write, edit, and publish your blog without ever leaving your terminal";
+    homepage = "https://github.com/bahdotsh/blogr";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.fnl ];
+    mainProgram = "blogr";
+  };
+})
