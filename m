From: "guttermonk" <guttermonk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cosmic-greeter: allow use with other WM/DE
Date: Sun, 27 Jul 2025 15:48:08 +0000
Message-ID: <428803.c3124503657@nixpkgs.nixlore.dev>
In-Reply-To: <428803@nixpkgs.nixlore.dev>
References: <428803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428803#issuecomment-3124503657
X-GitHub-Login: guttermonk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's still skipping the login and goes straight to a barebones/default hyprland session. When I go back to my last working config, the command you gave me gives me:
```
[default_session]
command = "/nix/store/094z0lry0xdf2p7zfqbdqc1flbl3jq9q-tuigreet-0.9.1/bin/tuigreet --remember --asterisks --container-padding 2 --time --time-format '%I:%M %p | %a • %h | %F' --cmd '/nix/store/vvilnmj3hld0fnyd0skh2s07rqicwfw1-hyprland-0.49.0/bin/Hyprland  > /dev/null' --theme 'container=darkgray;border=lightblue'"
user = "greeter"

[initial_session]
command = "/nix/store/vvilnmj3hld0fnyd0skh2s07rqicwfw1-hyprland-0.49.0/bin/Hyprland  > /dev/null"
user = "guttermonk"

[terminal]
vt = 1
```

EDIT: Also, when I try to do a full "nixos-rebuild switch" I get the following error:
`error: lib.meta.getExe': The first argument is of type set, but it should be a derivation instead.`

Fixed that error by changing this line, but it's still skipping the login and going straight to a barebones/default hyprland session. 
```
    services.displayManager.cosmic-greeter.loginSessionCommand = "${lib.getExe config.programs.hyprland.package}";
```
