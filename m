From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/17] music-assistant: disable default providers
Date: Mon, 29 Jun 2026 15:38:41 +0000
Message-ID: <536704.patch.e21205445368@nixpkgs.nixlore.dev>
In-Reply-To: <536704@nixpkgs.nixlore.dev>
References: <536704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536704/commits/e21205445368867f6c0c32a8a17515ddfa85dc94
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mu/music-assistant/disable-default-provider.diff | 12 ++++++++++++
 pkgs/by-name/mu/music-assistant/package.nix          |  4 ++++
 2 files changed, 16 insertions(+)
 create mode 100644 pkgs/by-name/mu/music-assistant/disable-default-provider.diff

diff --git a/pkgs/by-name/mu/music-assistant/disable-default-provider.diff b/pkgs/by-name/mu/music-assistant/disable-default-provider.diff
new file mode 100644
index 000000000000..a86aa4175cb7
--- /dev/null
+++ b/pkgs/by-name/mu/music-assistant/disable-default-provider.diff
@@ -0,0 +1,12 @@
+diff --git a/music_assistant/mass.py b/music_assistant/mass.py
+index 752f9e0af..9d7b3a521 100644
+--- a/music_assistant/mass.py
++++ b/music_assistant/mass.py
+@@ -923,6 +923,7 @@ async def _load_providers(self) -> None:
+         changes_made = False
+         newly_created_defaults: set[str] = set()
+         for default_provider, require_mdns in DEFAULT_PROVIDERS:
++            continue
+             if default_provider in default_providers_setup:
+                 # already processed/setup before, skip
+                 continue
diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
index ce6c3ad5ac4f..c66e51117c4d 100644
--- a/pkgs/by-name/mu/music-assistant/package.nix
+++ b/pkgs/by-name/mu/music-assistant/package.nix
@@ -80,6 +80,10 @@ pythonPackages.buildPythonApplication rec {
     #                          ^^^^^^^^^^^^^^^
     # E   IndexError: tuple index out of range
     ./fix-webserver-tests-in-sandbox.patch
+
+    # As providers must be configured through the nixos module, there is no gain
+    # if Music Assistant tries to enable some of them without the proper dependencies.
+    ./disable-default-provider.diff
   ];
 
   postPatch = ''
