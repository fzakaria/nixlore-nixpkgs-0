From: =?utf-8?q?Berk_=C3=96zk=C3=BCt=C3=BCk?= <berk@ozkutuk.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jj-stack: init at 1.2.1
Date: Sun, 02 Nov 2025 10:03:21 +0000
Message-ID: <457754.patch.ae69bf817d9f@nixpkgs.nixlore.dev>
In-Reply-To: <457754@nixpkgs.nixlore.dev>
References: <457754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457754/commits/ae69bf817d9f771055e253ecb77c84d91bc183e3
X-GitHub-Login: ozkutuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jj/jj-stack/package.nix | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/jj/jj-stack/package.nix

diff --git a/pkgs/by-name/jj/jj-stack/package.nix b/pkgs/by-name/jj/jj-stack/package.nix
new file mode 100644
index 000000000000..5c44f6858e92
--- /dev/null
+++ b/pkgs/by-name/jj/jj-stack/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  buildNpmPackage,
+  stdenv,
+  fetchFromGitHub,
+}:
+
+buildNpmPackage rec {
+  pname = "jj-stack";
+  version = "1.2.1";
+
+  src = fetchFromGitHub {
+    owner = "keanemind";
+    repo = "jj-stack";
+    rev = "v${version}";
+    sha256 = "sha256-fk+FZv4lu+noM6ig4NFGAlRy4AWdEjkLIDZZ877bKLs=";
+  };
+
+  npmDepsHash = "sha256-RVOnxdzSpgyxfS+EZS1oIlX+chUl8GyLXKrmVlEmLPg=";
+
+  meta = {
+    description = "Stacked PRs on GitHub for Jujutsu";
+    homepage = "https://github.com/keanemind/jj-stack";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.ozkutuk ];
+  };
+}
