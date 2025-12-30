From: "BatteredBunny" <BatteredBunny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/qui: init service
Date: Tue, 30 Dec 2025 13:37:34 +0000
Message-ID: <472934.rc2653030045@nixpkgs.nixlore.dev>
In-Reply-To: <472934.rc2637784544@nixpkgs.nixlore.dev>
References: <472934@nixpkgs.nixlore.dev> <472934.rc2637784544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472934#discussion_r2653030045
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qui.nix b/nixos/modules/services/torrent/qui.nix
> @@ -0,0 +1,121 @@
> [...]
> +        "network-online.target"
> +      ];
> +      wants = [ "network-online.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +
> +      serviceConfig = {
> +        Type = "simple";
> +        DynamicUser = true;

Testing the feature i don't think it works at all right now. [It starts whatever you give it with ``sh -c``](https://github.com/autobrr/qui/blob/e400af3d7b5996d866fa49d85a35dde5b30912d7/internal/api/handlers/EXTERNAL_PROGRAMS.md?plain=1#L73), and it complains about missing it. So i think bash should be added to the service PATH.

```json
{"level":"error","error":"exec: \"sh\": executable file not found in $PATH","program":"test","hash":"007425713928ad60f0c76fd9692a6e136a99d676","command":"[sh -c /etc/profiles/per-user/user/bin/tmux]","time":"2025-12-30T14:56:54+02:00","message":"External program failed to start"}
```

My preference would be an option in the module to soften the hardening to allow it access to outside folders if the user desires it. Something like this:
```nix
      lessenHardening = mkOption {
        type = bool;
        default = false;
        description = "Allow external tools to write to files outside of the service.";
      };
```

> I say LGTM. Further improvements can be made later!

but at same time i agree with this, i feel like this is extra functionality that can be improved on later, personally i dont think i would ever use this feature anyway.

On an unrelated note: i don't really like declaring the external tools via the qui GUI. Would be nice if we had an option to declare them in nix. If we had that option it would also simplify ``externalProgramAllowlist`` usage since it could be autofilled from whatever you declared in nix. e.g something like this:

```nix
externalTools = {
		my-notify-tool = writeShellApplication { # The path to this shell application would be added to externalProgramAllowlist and declared as an external tool
        	name = "my-notify-tool";
        	runtimeInputs = [
        		pkgs.ntfy
      		];
        	text = ``
         		ntfy publish mytopic "{hash} {name} sending info about torrent" # This template replacement part probably wouldn't work in this pseudo code example but you will get the general concept
        	``;
      };
};
```

As far as i can tell its not possible to declare external tools in config right now but can always be added to qui.
