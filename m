From: "James LaChance" <fatboyxpc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zsh-artisan: init at 0-unstable-2015-12-08
Date: Sat, 30 May 2026 22:05:30 +0000
Message-ID: <526144.patch.ff7e147c1877@nixpkgs.nixlore.dev>
In-Reply-To: <526144@nixpkgs.nixlore.dev>
References: <526144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526144/commits/ff7e147c187796bedbe06610a14bca5df5b9e190
X-GitHub-Login: FatBoyXPC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zs/zsh-artisan/package.nix | 38 +++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/zs/zsh-artisan/package.nix

diff --git a/pkgs/by-name/zs/zsh-artisan/package.nix b/pkgs/by-name/zs/zsh-artisan/package.nix
new file mode 100644
index 000000000000..06ffdad5966d
--- /dev/null
+++ b/pkgs/by-name/zs/zsh-artisan/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "zsh-artisan";
+  version = "0-unstable-2025-12-08";
+
+  src = fetchFromGitHub {
+    owner = "jessarcher";
+    repo = "zsh-artisan";
+    rev = "4063d53fd310f715c7a8fb7d4e133812ef0b3128";
+    hash = "sha256-O0Tn9zQWR0i7UWJ9VtOvxjqpqz9Sj7aKogdHZSOATC0=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+  installPhase = ''
+    runHook preInstall
+
+    install -D artisan.plugin.zsh --target-directory=$out/share/zsh-artisan
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Laravel artisan plugin for zsh";
+    longDescription = ''
+      Laravel artisan plugin for zsh to help you to run artisan from anywhere in the project tree,
+      with auto-completion, and it can automatically open files created by artisan!
+    '';
+    homepage = "https://github.com/jessarcher/zsh-artisan";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.FatBoyXPC ];
+  };
+}
