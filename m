From: "lopter" <lopter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/syncthing: add api key option and fix `override{Folder,Device}s` handling
Date: Mon, 22 Sep 2025 15:54:12 +0000
Message-ID: <441818.rc2369137003@nixpkgs.nixlore.dev>
In-Reply-To: <441818.rc2368451143@nixpkgs.nixlore.dev>
References: <441818@nixpkgs.nixlore.dev> <441818.rc2368451143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441818#discussion_r2369137003
X-GitHub-Login: lopter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
> @@ -285,6 +285,8 @@
>  
>  - `services.pds` has been renamed to `services.bluesky-pds`.
>  
> +- `services.syncthing` now includes an `apiKeyFile` option and the behavior of `overrideFolders`/`overrideDevices` has been fixed so that pre-existing folders or devices aren't re-created on startup anymore meaning any change to a folder or device done manually through the GUI or API does not get reset.

Hello @Enzime, thanks for the follow-up!

> Isn't the point for the Syncthing service to be as declarative as possible so that it matches your configuration?

This sounds like the point of NixOS in general.

The way I have been thinking about (and using) `override{Folder,Device}s` is that setting them to `false` is useful for provisioning, before things are handed out to users.

> This sounds like it should be gated by a new option like `users.mutableUsers`

I had not thought of it, if we read [its description], it does feel like `override{Folder,Device}s` but "reversed" (i.e. `mutableFolders = true` would be equivalent to `overrideFolders = false`). When `mutableUsers` is true, then manually created users are kept and any user that clashes with the NixOS configuration gets overridden[^merged] with the NixOS configuration except for its password.

If we ignore this PR, then `override{Folder,Device}s` already behave like `users.mutableUsers`:

- When set to true (`mutableUsers = false`) then everything is overridden and extra devices or folders are cleaned-up;
- When set to false (`mutableUsers = true`) then everything is overridden but extra devices or folders are kept.

When laid out like that we can see that everything is overridden in both cases, and the difference is really about whether "undefined" folders or devices are kept. This feels like a problem with the naming to me (or at least the current description of the options).

My use case is: I manage servers, and I offer individual Syncthing instances on those servers. If I look back at [my own configuration], what I am trying to do is to make sure a particular folder is provisioned. I actually don't provision any devices, but it would actually be nice to list (provision) the servers so that they sync with each other. Users need to be able to add their own (client) devices on their Syncthing (servers) instances. It feels like I could be using `overrideFolders = true` and `overrideDevices = false`.

So maybe this boils down to a description/wording problem. OTOH, if we want to have full merge semantics with `override{Folder,Device}s = false` then this is probably a full re-write of the `syncthing-init` service in something else than bash.

Wdyt?

[^merged]: I am guessing this is what "merged" with `/etc/{passwd,group}` means, but I could be wrong: e.g. if `gecos` is set locally but not in the NixOS configuration, is that kept for an user that exists in a NixOS configuration with `mutableUsers = true`?

[its description]: https://github.com/NixOS/nixpkgs/blob/af927975bef0ca70d91ac0e962d22713c2b6e44c/nixos/modules/config/users-groups.nix#L683-L702
[my own configuration]: https://github.com/lopter/clan-destiny/blob/2178cf6713f639474be3896a3e3e2cd99ac705a8/library/nix/nixosModules/syncthing.nix#L174-L204
