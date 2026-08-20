From: "pancho horrillo" <pancho@pancho.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/doc/running-nixos-tests: Fix System Reqs
Date: Thu, 20 Aug 2026 12:16:47 +0000
Message-ID: <554680.patch.16e3006062cd@nixpkgs.nixlore.dev>
In-Reply-To: <554680@nixpkgs.nixlore.dev>
References: <554680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554680/commits/16e3006062cd2ce214fe008ab3e3018433c7db43
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As stated in the Nix Reference Manual¹:

    "A configuration setting usually overrides any previous value.
    However, for settings that take a list of items, you can prefix the
    name of the setting by extra- to append to the previous value."

On Linux at least, Nix ships a busybox shell² as the default value for
nix.settings.sandbox-paths.

Use thus nix.settings.extra-sandbox-paths as to not override the
implicit default value of nix.settings.sandbox-paths, since not having
busybox there causes issues with nixos-rebuild at least.

This choice is consistent with other parts of the documentation:
- https://github.com/NixOS/nixpkgs/blob/1ff04dd8c1544c0c64b7a7e03e879158d2175a8d/nixos/modules/config/nix.nix#L277-L288
- https://github.com/NixOS/nixpkgs/blob/1ff04dd8c1544c0c64b7a7e03e879158d2175a8d/nixos/lib/testing/run.nix#L43
- https://github.com/NixOS/nixpkgs/blob/1ff04dd8c1544c0c64b7a7e03e879158d2175a8d/nixos/modules/virtualisation/nspawn-container/run-nspawn/src/run_nspawn/__init__.py#L94-L97

¹: https://nix.dev/manual/nix/2.34/command-ref/conf-file.html?highlight=extra-#file-format
²: with nix.settings.sandbox-paths unset, run: nix config show sandbox-paths
---
 nixos/doc/manual/development/running-nixos-tests.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/development/running-nixos-tests.section.md b/nixos/doc/manual/development/running-nixos-tests.section.md
index dac7f97a2c4d..3b1093f20a2a 100644
--- a/nixos/doc/manual/development/running-nixos-tests.section.md
+++ b/nixos/doc/manual/development/running-nixos-tests.section.md
@@ -59,6 +59,6 @@ To make this path available, set the following option:
 
 ```nix
 {
-  nix.settings.sandbox-paths = [ "/dev/net" ];
+  nix.settings.extra-sandbox-paths = [ "/dev/net" ];
 }
 ```
