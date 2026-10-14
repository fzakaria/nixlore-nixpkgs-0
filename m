From: "epwv" <281472559+epwv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.discord-protos: init at 0.0.2
Date: Wed, 14 Oct 2026 16:46:54 +0000
Message-ID: <574061.patch.83f884328214@nixpkgs.nixlore.dev>
In-Reply-To: <574061@nixpkgs.nixlore.dev>
References: <574061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574061/commits/83f884328214d50af0d5f1f4fcfa79b3eed28142
X-GitHub-Login: owainxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/discord-protos/default.nix | 31 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/python-modules/discord-protos/default.nix

diff --git a/pkgs/development/python-modules/discord-protos/default.nix b/pkgs/development/python-modules/discord-protos/default.nix
new file mode 100644
index 000000000000..d4b3dbf02b9f
--- /dev/null
+++ b/pkgs/development/python-modules/discord-protos/default.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  protobuf,
+}:
+
+buildPythonPackage rec {
+  pname = "discord-protos";
+  version = "0.0.2";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-I5U6BfMr7ttAtwjsS0V1MKYZaknI110zeukoKipByZc=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ protobuf ];
+
+  pythonImportsCheck = [ "discord_protos" ];
+
+  meta = {
+    description = "Discord's protocol buffer definitions for Python";
+    homepage = "https://github.com/dolfies/discord-protos";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ epwv ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 745b2638d445..75f9b64eaefb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4450,6 +4450,8 @@ self: super: with self; {
 
   discogs-client = callPackage ../development/python-modules/discogs-client { };
 
+  discord-protos = callPackage ../development/python-modules/discord-protos { };
+
   discord-webhook = callPackage ../development/python-modules/discord-webhook { };
 
   discordpy = callPackage ../development/python-modules/discordpy { };
