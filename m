From: "SchweGELBin" <abramjannikmichael06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] ryuldn: init at 0-unstable-2025-11-10
Date: Tue, 04 Nov 2025 23:03:24 +0000
Message-ID: <458646.patch.6339c806d277@nixpkgs.nixlore.dev>
In-Reply-To: <458646@nixpkgs.nixlore.dev>
References: <458646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458646/commits/6339c806d27737322c9a8ffea0dfe34c7a73d6a9
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ry/ryuldn/deps.json   | 37 +++++++++++++++++++++++++
 pkgs/by-name/ry/ryuldn/package.nix | 43 ++++++++++++++++++++++++++++++
 2 files changed, 80 insertions(+)
 create mode 100644 pkgs/by-name/ry/ryuldn/deps.json
 create mode 100644 pkgs/by-name/ry/ryuldn/package.nix

diff --git a/pkgs/by-name/ry/ryuldn/deps.json b/pkgs/by-name/ry/ryuldn/deps.json
new file mode 100644
index 000000000000..e38f1cdc95df
--- /dev/null
+++ b/pkgs/by-name/ry/ryuldn/deps.json
@@ -0,0 +1,37 @@
+[
+  {
+    "pname": "NetCoreServer",
+    "version": "8.0.7",
+    "hash": "sha256-RUYic8uAgJGdhUCrMJQULKlHB6xvw9H1lnNGU1axNZw="
+  },
+  {
+    "pname": "NetTopologySuite",
+    "version": "2.5.0",
+    "hash": "sha256-nIjkrfQwb8BDbtyLFoKLn5+KklbfW60Dxb1Op9t58lM="
+  },
+  {
+    "pname": "NRedisStack",
+    "version": "0.11.0",
+    "hash": "sha256-UxMIB8q5QQHtrLG9rOUIm3YlDXHtRKXVA589S8U5pko="
+  },
+  {
+    "pname": "Pipelines.Sockets.Unofficial",
+    "version": "2.2.8",
+    "hash": "sha256-4wKlgwM14Ik6WyB/MBDPKhfx9GHeZD2R20OLyRz2sF0="
+  },
+  {
+    "pname": "StackExchange.Redis",
+    "version": "2.6.122",
+    "hash": "sha256-MIIM8KZSLsGvYnBKFto4RnXV4h5GFQp5Y7UmNopiDIo="
+  },
+  {
+    "pname": "System.IO.Pipelines",
+    "version": "5.0.1",
+    "hash": "sha256-2zT5uBiyYm+jLIoJppIKJttTtpcMNKxd7Li0QEVjbv8="
+  },
+  {
+    "pname": "System.Memory",
+    "version": "4.5.4",
+    "hash": "sha256-3sCEfzO4gj5CYGctl9ZXQRRhwAraMQfse7yzKoRe65E="
+  }
+]
diff --git a/pkgs/by-name/ry/ryuldn/package.nix b/pkgs/by-name/ry/ryuldn/package.nix
new file mode 100644
index 000000000000..98fb5bbb4605
--- /dev/null
+++ b/pkgs/by-name/ry/ryuldn/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildDotnetModule,
+  fetchFromGitLab,
+}:
+
+buildDotnetModule (finalAttrs: {
+  pname = "ryuldn";
+  version = "0-unstable-2025-11-10";
+
+  src = fetchFromGitLab {
+    domain = "git.ryujinx.app";
+    owner = "Ryubing";
+    repo = "ldn";
+    rev = "a0c24aab984cfeb93428cae29e35296a880ff6fa";
+    hash = "sha256-l4twKew1+nMQIslFUiZzX2La1uptGx3Fqmh30pZlyuk=";
+  };
+
+  projectFile = "LanPlayServer.csproj";
+  nugetDeps = ./deps.json;
+
+  dotnetFlags = [ "-p:PublishAOT=false" ];
+
+  postInstall = "cp ${finalAttrs.src}/Utils/gamelist.json $out";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  meta = {
+    homepage = "https://ldn.ryujinx.app";
+    description = "Backend server for using LDN functionality for playing with those who aren't local.";
+    longDescription = ''
+      This server drives multiplayer "matchmaking" in Ryujinx's local wireless implementation.
+      Players can create "networks" on the server, which can then be scanned and found by other players
+      as if they were within that network's range. The server entirely manages the network information
+      and player join/leave lifecycle for all games created.
+    '';
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.SchweGELBin ];
+    platforms = lib.platforms.unix;
+    mainProgram = "LanPlayServer";
+  };
+})
