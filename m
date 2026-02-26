From: "Akihiro Saiki" <sk@myuu.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] git-credential-1password: init at v1.3.0
Date: Thu, 26 Feb 2026 09:44:06 +0000
Message-ID: <494309.patch.60bd27a1b954@nixpkgs.nixlore.dev>
In-Reply-To: <494309@nixpkgs.nixlore.dev>
References: <494309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494309/commits/60bd27a1b954262e996735eeaf2b9e564b25a154
X-GitHub-Login: Nanamiiiii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gi/git-credential-1password/package.nix   | 28 +++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/gi/git-credential-1password/package.nix

diff --git a/pkgs/by-name/gi/git-credential-1password/package.nix b/pkgs/by-name/gi/git-credential-1password/package.nix
new file mode 100644
index 000000000000..0c675308db35
--- /dev/null
+++ b/pkgs/by-name/gi/git-credential-1password/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "git-credential-1password";
+  version = "1.3.0";
+
+  src = fetchFromGitHub {
+    owner = "ethrgeist";
+    repo = pname;
+    tag = "v${version}";
+    hash = "sha256-KiMpBQ4jEm2pXRitfZLEyGjkKJHC2KNKIX8tfenVTAw=";
+  };
+
+  vendorHash = null;
+
+  meta = {
+    description = "A git credential helper for 1Password";
+    homepage = "https://github.com/ethrgeist/git-credential-1password";
+    changelog = "https://github.com/ethrgeist/git-credential-1password/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ nanamiiiii ];
+    mainProgram = "git-credential-1password";
+  };
+}
