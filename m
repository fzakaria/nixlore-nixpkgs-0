From: "Samuel Silva" <samuel@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] renode-unstable: fix changelog URL
Date: Tue, 28 Apr 2026 13:57:36 +0000
Message-ID: <514427.patch.bb060adb6f19@nixpkgs.nixlore.dev>
In-Reply-To: <514427@nixpkgs.nixlore.dev>
References: <514427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514427/commits/bb060adb6f1960cf5bfc9972bb9dd8cb9d5b8e0e
X-GitHub-Login: znaniye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The inherited changelog from renode pointed to the stable release tag.
Override it to point to the actual commit used by renode-unstable.
---
 pkgs/by-name/re/renode-unstable/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/re/renode-unstable/package.nix b/pkgs/by-name/re/renode-unstable/package.nix
index b59fa4432d8f..f6cdcf232dbf 100644
--- a/pkgs/by-name/re/renode-unstable/package.nix
+++ b/pkgs/by-name/re/renode-unstable/package.nix
@@ -32,6 +32,10 @@ renode.overrideAttrs (old: rec {
     mv src/Renode/Properties/AssemblyInfo.template src/Renode/Properties/AssemblyInfo.cs
   '';
 
+  meta = old.meta // {
+    changelog = "https://github.com/renode/renode/blob/${src.rev}/CHANGELOG.rst";
+  };
+
   passthru = old.passthru // {
     updateScript = ./update.sh;
   };
