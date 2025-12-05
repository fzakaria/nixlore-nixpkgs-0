From: "YuanYuYuan" <YuanYuYuan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] television: remove the unexpected key bindings
Date: Fri, 05 Dec 2025 09:35:05 +0000
Message-ID: <467061.c3616023007@nixpkgs.nixlore.dev>
In-Reply-To: <467061@nixpkgs.nixlore.dev>
References: <467061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467061#issuecomment-3616023007
X-GitHub-Login: YuanYuYuan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Personally I would prefer that rather than removing all the binds completely to just patch it out as is done in your config as it's pretty straight forward to

Thank you for the suggestion. I have fixed it like this.

 ```diff
 diff --git a/pkgs/by-name/te/television/package.nix b/pkgs/by-name/te/television/package.nix
index 1ed08ec1a4d0..13c0ef10cebe 100644
--- a/pkgs/by-name/te/television/package.nix
+++ b/pkgs/by-name/te/television/package.nix
@@ -39,6 +39,27 @@ let
     # https://github.com/NixOS/nixpkgs/pull/423662#issuecomment-3156362941
     doCheck = false;
 
+    postPatch = ''
+      # Remove keybinding overrides from shell completion scripts
+      # Users should configure their own keybindings
+
+      # Bash: Remove bind commands
+      sed -i '/^# Bind the functions to key combinations/,$d' \
+        television/utils/shell/completion.bash
+
+      # Fish: Remove bind commands for both modes
+      sed -i '/^for mode in default insert/,$d' \
+        television/utils/shell/completion.fish
+
+      # Nushell: Remove keybinding configuration
+      sed -i '/^# Bind custom keybindings/,$d' \
+        television/utils/shell/completion.nu
+
+      # Zsh: Remove zle and bindkey commands
+      sed -i '/^zle -N tv-smart-autocomplete/,$d' \
+        television/utils/shell/completion.zsh
+    '';
+
     postInstall = ''
       installManPage target/${stdenv.hostPlatform.rust.cargoShortTarget}/assets/tv.1
 
```
