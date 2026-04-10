From: =?utf-8?q?Andr=C3=A9_Lima?= <me@limwa.pt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos-rebuild-ng: add model for CLI arguments
Date: Fri, 10 Apr 2026 02:45:12 +0000
Message-ID: <508503.patch.3fb582c33191@nixpkgs.nixlore.dev>
In-Reply-To: <508503@nixpkgs.nixlore.dev>
References: <508503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508503/commits/3fb582c331910c4751800df06ff324bd1af063ba
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../src/nixos_rebuild/models.py               | 40 +++++++++++++++++++
 1 file changed, 40 insertions(+)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py
index ad28e368c2f5..9ed2d6381bdb 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py
@@ -196,6 +196,46 @@ class GroupedNixArgs:
         )
 
 
+@dataclass
+class NixOSRebuildArgs:
+    # The fields in this class are equivalent to CLI arguments.
+    #
+    # However, this list is not exhaustive and there are many arguments that
+    # are not present here. Instead, we prefer to only include the ones that are
+    # relevant for the logic of the program, and pass the rest as flags to the
+    # Nix commands (see `GroupedNixArgs`).
+
+    v: int
+    help: bool
+    debug: bool
+    file: str | None
+    attr: str | None
+    flake: str | bool | None
+    install_bootloader: bool
+    profile_name: str
+    specialisation: str | None
+    rollback: bool
+    store_path: str | None
+    upgrade: bool
+    upgrade_all: bool
+    json: bool
+    ask_sudo_password: bool
+    sudo: bool
+    no_reexec: bool
+    build_host: str | None
+    target_host: str | None
+    image_variant: str | None
+    diff: bool
+    action: Action | None
+
+    # Deprecated options
+    install_grub: bool
+    use_remote_sudo: bool
+    no_ssh_tty: bool
+    fast: bool
+    no_build_nix: bool
+
+
 @dataclass(frozen=True)
 class Profile:
     name: str
