From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] nixos-rebuild-ng: flake_resolved -> flake_path
Date: Thu, 30 Jul 2026 22:40:35 +0000
Message-ID: <547573.patch.f914a7e33e5c@nixpkgs.nixlore.dev>
In-Reply-To: <547573@nixpkgs.nixlore.dev>
References: <547573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547573/commits/f914a7e33e5c471eae1382b53bf2acf70c23b71d
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py      | 3 +--
 .../ni/nixos-rebuild-ng/src/nixos_rebuild/repl.nix.template    | 2 +-
 2 files changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
index f79f8e7c8808..03ce2e9660b1 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
@@ -601,9 +601,8 @@ def repl_flake(flake: Flake, flake_flags: Args | None = None) -> None:
         files(__package__).joinpath(FLAKE_REPL_TEMPLATE).read_text()
     ).substitute(
         flake=flake,
-        flake_path=flake.resolve_path_if_exists(),
         # Normalize flake url to respect VSC if present:
-        flake_resolved=get_flake_metadata(flake, flake_flags)["resolvedUrl"],
+        flake_path=get_flake_metadata(flake, flake_flags)["resolvedUrl"],
         flake_attr=flake.attr,
         bold="\033[1m",
         blue="\033[34;1m",
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/repl.nix.template b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/repl.nix.template
index 37d93f9597a3..76c5ab2977ac 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/repl.nix.template
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/repl.nix.template
@@ -1,6 +1,6 @@
 # vim: set syntax=nix:
 let
-  flake = builtins.getFlake ''${flake_resolved}'';
+  flake = builtins.getFlake ''${flake_path}'';
   configuration = flake.${flake_attr};
   motd = ''
     $${"\n"}
