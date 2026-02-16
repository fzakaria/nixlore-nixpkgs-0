From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llmfit: init at 0.1.9
Date: Mon, 16 Feb 2026 14:55:06 +0000
Message-ID: <491069.patch.61c41db96e71@nixpkgs.nixlore.dev>
In-Reply-To: <491069@nixpkgs.nixlore.dev>
References: <491069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491069/commits/61c41db96e711bf572d5dcf34957e3011651d842
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/by-name/ll/llmfit/package.nix | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/ll/llmfit/package.nix

diff --git a/pkgs/by-name/ll/llmfit/package.nix b/pkgs/by-name/ll/llmfit/package.nix
new file mode 100644
index 000000000000..fc414cf95d54
--- /dev/null
+++ b/pkgs/by-name/ll/llmfit/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "llmfit";
+  version = "0.1.9";
+
+  src = fetchFromGitHub {
+    owner = "AlexsJones";
+    repo = "llmfit";
+    tag = "v${finalAttrs.version}";
+    sha256 = "sha256-Pp68JwTwcP1uNJGbLZK9DbmKlpNixjCQvPkIlnx53JE=";
+  };
+
+  cargoHash = "sha256-hgeq2E9APaNdlB2z6QdH1i5jFhclezXj3Ai/Y1QfQFY=";
+
+  meta = {
+    description = "Find what runs on your hardware";
+    homepage = "https://github.com/AlexsJones/llmfit";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      matthiasbeyer
+    ];
+    mainProgram = "llmfit";
+  };
+})
