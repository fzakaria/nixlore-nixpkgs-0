From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fishPlugins.fish-scripting: init at 0-unstable-2024-09-19
Date: Wed, 22 Apr 2026 20:17:34 +0000
Message-ID: <512482.c4299639173@nixpkgs.nixlore.dev>
In-Reply-To: <512482@nixpkgs.nixlore.dev>
References: <512482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512482#issuecomment-4299639173
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also scrap the check for now. I can't get it to work by extending `buildFishPlugin` to add `checkConfDirs` or by doing `source conf.d/fish-scripting.fish` explicitly. The build succeeds, but the logs tell a different story:
```
fish: Unknown command: md
/nix/store/6410fxwxr23pqpljbbd0jbhjpc9gnsg7-fishplugin-fish-scripting-0-unstable-2024-09-19-test (line 2):
md a/b/c/d
^^
cd: The directory 'a/b/c/d' does not exist
embedded:functions/cd.fish (line 34):
    builtin cd $argv
    ^
in function 'cd' with arguments 'a/b/c/d'
        called on line 3 of file /nix/store/6410fxwxr23pqpljbbd0jbhjpc9gnsg7-fishplugin-fish-scripting-0-unstable-2024-09-19-test
fish: Unknown command: .4
/nix/store/6410fxwxr23pqpljbbd0jbhjpc9gnsg7-fishplugin-fish-scripting-0-unstable-2024-09-19-test (line 4):
.4
^^
```
