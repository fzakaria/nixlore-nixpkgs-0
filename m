From: "Himadri Bhattacharjee" <107522312+lavafroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kitcat: init at 2.0.2
Date: Fri, 17 Oct 2025 03:09:41 +0000
Message-ID: <452800.patch.59b318bde936@nixpkgs.nixlore.dev>
In-Reply-To: <452800@nixpkgs.nixlore.dev>
References: <452800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452800/commits/59b318bde9369bbc26208b0c0ebfb5aa8cd5833c
X-GitHub-Login: lavafroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/kitcat/default.nix         | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/kitcat/default.nix

diff --git a/pkgs/development/python-modules/kitcat/default.nix b/pkgs/development/python-modules/kitcat/default.nix
new file mode 100644
index 000000000000..cad134c4a49f
--- /dev/null
+++ b/pkgs/development/python-modules/kitcat/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildPythonPackage,
+  matplotlib,
+  fetchFromGitHub,
+  uv-build,
+}:
+
+buildPythonPackage rec {
+  pname = "kitcat";
+  version = "2.0.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "mil-ad";
+    repo = "kitcat";
+    tag = "v${version}";
+    hash = "sha256-r3AIsHQKGVrRzxXszupp8ZjgbjGHv4QJ75IEhgiOUm4=";
+  };
+
+  buildInputs = [ matplotlib ];
+  build-system = [ uv-build ];
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.11.13,<0.12.0" "uv_build"
+  '';
+
+  meta = {
+    description = "Matplotlib backend for direct plotting in the terminal using Kitty graphics protocol";
+    homepage = "https://github.com/mil-ad/kitcat";
+    changelog = "https://github.com/mil-ad/kitcat/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.lavafroth ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 59c777b281b3..277398755aa9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7871,6 +7871,8 @@ self: super: with self; {
 
   kiss-headers = callPackage ../development/python-modules/kiss-headers { };
 
+  kitcat = callPackage ../development/python-modules/kitcat { };
+
   kitchen = callPackage ../development/python-modules/kitchen { };
 
   kivy = callPackage ../development/python-modules/kivy { };
