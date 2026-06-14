From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anki-sync-server: add support for hashed passwords
Date: Sun, 14 Jun 2026 23:39:35 +0000
Message-ID: <531729.rc3410444031@nixpkgs.nixlore.dev>
In-Reply-To: <531729.patch.fe8528d53376@nixpkgs.nixlore.dev>
References: <531729@nixpkgs.nixlore.dev> <531729.patch.fe8528d53376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531729#discussion_r3410444031
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/anki-sync-server.nix b/nixos/modules/services/misc/anki-sync-server.nix
> @@ -69,6 +69,17 @@ in
>        description = "Whether to open the firewall for the specified port.";
>      };
>  
> +    hashedPasswords = mkOption {

I think there is no point in making cleartext passwords a possibility. Hashed passwords should be the default for obvious reasons. So I suggest to enable it by default from 26.11, like I'm doing it in #519214, which will only affect people with 26.11 installations and thus there's no need for backwards compatibility.

Edit: If people actually want cleartext passwords, they are free to override this environment variable, but I don't think it should be made configurable with a new option. I just don't see the point.

```
PASSWORDS_HASHED = lib.mkIf (lib.versionAtLeast config.system.stateVersion "26.11") "1";
```
