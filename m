From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/atuin: add system-wide atuin program option
Date: Wed, 08 Apr 2026 12:05:44 +0000
Message-ID: <498887.rc3051185210@nixpkgs.nixlore.dev>
In-Reply-To: <498887.patch.3770285fd9bd@nixpkgs.nixlore.dev>
References: <498887@nixpkgs.nixlore.dev> <498887.patch.3770285fd9bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498887#discussion_r3051185210
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/atuin.nix b/nixos/modules/programs/atuin.nix
> @@ -0,0 +1,234 @@
> [...]
> +      systemd.user.sockets.atuin-daemon = {
> +        unitConfig = {
> +          Description = "Atuin daemon socket";
> +        };
> +        socketConfig = {
> +          ListenStream = "%t/atuin/atuin.sock";
> +          SocketMode = "0600";
> +          DirectoryMode = "0700";

```suggestion
          SocketMode = "0640";
          DirectoryMode = "0740";
```
