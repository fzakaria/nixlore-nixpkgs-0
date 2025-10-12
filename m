From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/47] nixos/shadow: use /bin/sh as default userDefaultShell
Date: Sun, 12 Oct 2025 12:30:31 +0000
Message-ID: <451326.patch.e8b9d879ce13@nixpkgs.nixlore.dev>
In-Reply-To: <451326@nixpkgs.nixlore.dev>
References: <451326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451326/commits/e8b9d879ce13b37915bf3b7988976fdbbfe45c9c
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default was previously set by the bash module. It's not set directly
here (to the compiled in value) of the shadow package to allow disabling
the bash module.

Note that this doesn't mean that the effective default shell of a normal
NixOS installation has changed. It is still bash.
---
 nixos/modules/programs/shadow.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/programs/shadow.nix b/nixos/modules/programs/shadow.nix
index 049d5d0c78a7..12c9a84333bf 100644
--- a/nixos/modules/programs/shadow.nix
+++ b/nixos/modules/programs/shadow.nix
@@ -158,6 +158,8 @@ in
         This must not be a store path, since the path is
         used outside the store (in particular in /etc/passwd).
       '';
+      # /bin/sh is also the compiled in default of the shadow package.
+      default = "/bin/sh";
       example = lib.literalExpression "pkgs.zsh";
       type = lib.types.either lib.types.path lib.types.shellPackage;
     };
