From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ankiAddons.puppy-reinforcement: init at 1.1.1
Date: Thu, 14 Aug 2025 19:31:51 +0000
Message-ID: <429180.r3121854189@nixpkgs.nixlore.dev>
In-Reply-To: <429180@nixpkgs.nixlore.dev>
References: <429180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429180#pullrequestreview-3121854189
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Right now, this only works when `withConfig` is used, because the add-on expects `user_files` to exist. I think it would be reasonable to ensure `user_files` always exists instead of just when `withConfig` is used. I've included a diff for that change below:

```diff
diff --git a/pkgs/games/anki/addons/anki-utils.nix b/pkgs/games/anki/addons/anki-utils.nix
index 56096cf0f4c0..f27d4f511c57 100644
--- a/pkgs/games/anki/addons/anki-utils.nix
+++ b/pkgs/games/anki/addons/anki-utils.nix
@@ -54,7 +54,7 @@
         installPhase = ''
           runHook preInstall
 
-          mkdir -p "$out/$installPrefix"
+          mkdir -p "$out/$installPrefix/user_files"
           find . -mindepth 1 -maxdepth 1 | xargs -d'\n' mv -t "$out/$installPrefix/"
 
           runHook postInstall
@@ -89,7 +89,6 @@
                 rm -f meta.json
                 ln -s ${addonMetaConfig} meta.json
 
-                mkdir -p user_files
                 ${
                   if (userFiles != null) then
                     ''

```
