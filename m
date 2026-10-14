From: "epwv" <281472559+epwv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.discord-py-self: init at 2.1.0-unstable-2026-10-10
Date: Wed, 14 Oct 2026 16:46:55 +0000
Message-ID: <574061.patch.e56fa184a640@nixpkgs.nixlore.dev>
In-Reply-To: <574061@nixpkgs.nixlore.dev>
References: <574061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574061/commits/e56fa184a64069224f58a3990d270a67ffff9f65
X-GitHub-Login: owainxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../discord-py-self/default.nix               | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/discord-py-self/default.nix

diff --git a/pkgs/development/python-modules/discord-py-self/default.nix b/pkgs/development/python-modules/discord-py-self/default.nix
new file mode 100644
index 000000000000..64a99b391df5
--- /dev/null
+++ b/pkgs/development/python-modules/discord-py-self/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonAtLeast,
+  setuptools,
+  aiohttp,
+  audioop-lts,
+  curl-cffi,
+  davey,
+  discord-protos,
+  pynacl,
+  tzlocal,
+}:
+
+buildPythonPackage {
+  pname = "discord-py-self";
+  version = "2.1.0-unstable-2026-10-10";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "dolfies";
+    repo = "discord.py-self";
+    rev = "2ba64a9a997e151a9c259984e0a179b1fdf4aff4";
+    hash = "sha256-3SzDET0R+x79pmzPL8FEWYHfKG43ySEZlmQ+3spErhg=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aiohttp
+    curl-cffi
+    discord-protos
+    tzlocal
+  ]
+  ++ lib.optional (pythonAtLeast "3.13") audioop-lts;
+
+  optional-dependencies.voice = [
+    davey
+    pynacl
+  ];
+
+  pythonRelaxDeps = [ "curl_cffi" ];
+
+  pythonImportsCheck = [ "discord" ];
+
+  meta = {
+    description = "Python wrapper for the Discord user API";
+    homepage = "https://github.com/dolfies/discord.py-self";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ epwv ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 75f9b64eaefb..dcffe8e90b7c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4452,6 +4452,8 @@ self: super: with self; {
 
   discord-protos = callPackage ../development/python-modules/discord-protos { };
 
+  discord-py-self = callPackage ../development/python-modules/discord-py-self { };
+
   discord-webhook = callPackage ../development/python-modules/discord-webhook { };
 
   discordpy = callPackage ../development/python-modules/discordpy { };
