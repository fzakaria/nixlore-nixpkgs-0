From: "Alex Kwiatkowski" <alex+git@fremantle.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sift-rs: add package for rupurt/sift
Date: Tue, 10 Mar 2026 15:50:27 +0000
Message-ID: <498569.patch.d4e349b17ba7@nixpkgs.nixlore.dev>
In-Reply-To: <498569@nixpkgs.nixlore.dev>
References: <498569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498569/commits/d4e349b17ba77f8c929689fd783d28def0644334
X-GitHub-Login: rupurt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix     |  5 +++++
 pkgs/by-name/si/sift-rs/package.nix | 29 +++++++++++++++++++++++++++++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/si/sift-rs/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 00e0d4b59bbe..b4462f76ae1b 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -23431,6 +23431,11 @@
     githubId = 6445619;
     name = "Ruben Cano Diaz";
   };
+  rupurt = {
+    name = "Alex Kwiatkowski";
+    github = "rupurt";
+    githubId = 680789;
+  };
   RudiOnTheAir = {
     name = "Rüdiger Schwoon";
     email = "wolf@schwoon.info";
diff --git a/pkgs/by-name/si/sift-rs/package.nix b/pkgs/by-name/si/sift-rs/package.nix
new file mode 100644
index 000000000000..56f776404e54
--- /dev/null
+++ b/pkgs/by-name/si/sift-rs/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "sift-rs";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "rupurt";
+    repo = "sift";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-1ngTLt5whz5NT2aklwPnx7PaR9iUfq8niHtMWUXbnSU=";
+  };
+
+  cargoHash = "sha256-/1HbCyTl6uEmzxEqLxzQKyC6zqIx7RkPbewbKBwXTqw=";
+
+  doCheck = false;
+
+  meta = {
+    description = "Standalone Rust CLI for local document retrieval in agentic coding workflows";
+    homepage = "https://github.com/rupurt/sift";
+    license = lib.licenses.mit;
+    mainProgram = "sift";
+    maintainers = with lib.maintainers; [ rupurt ];
+  };
+})
