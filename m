From: "KieranBeals" <KieranBeals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: obsidian: Error: Command "--ozone-platform=wayland" not found
Date: Wed, 11 Feb 2026 16:34:19 +0000
Message-ID: <489339.c3885578171@nixpkgs.nixlore.dev>
In-Reply-To: <489339@nixpkgs.nixlore.dev>
References: <489339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489339#issuecomment-3885578171
X-GitHub-Login: KieranBeals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to work for 1.12.0:
```
kieran@hephaestus:~/Documents/Notes/ > obsidian version
2026-02-11 16:16:20 Loading updated app package /home/kieran/.config/obsidian/obsidian-1.12.0.asar
1.12.0 (installer 1.11.5)
```

After updating my inputs, it seems to still work.
```
kieran@hephaestus:~/Documents/Notes/ > obsidian version
2026-02-11 16:30:43 Loading updated app package /home/kieran/.config/obsidian/obsidian-1.12.1.asar
1.12.0 (installer 1.11.5)
kieran@hephaestus:~/Documents/Notes/ > nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.7-zen1, NixOS, 26.05 (Yarara), 26.05.20260208.d6c7193`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/gnf2ayqhb31qvgh1s9mg3aqaj9378cg7-source`
kieran@hephaestus:~/Documents/Notes/ > obsidian version
2026-02-11 16:30:43 Loading updated app package /home/kieran/.config/obsidian/obsidian-1.12.1.asar
1.12.0 (installer 1.11.5)
```
Other Obsidian cli commands work as well.

@KucharczykL do you have any overlays on Obsidian?
If so, remove them and give this a try it may fix your issue.
```nix
environment.systemPackages = with pkgs; [
    obsidian
];
```
