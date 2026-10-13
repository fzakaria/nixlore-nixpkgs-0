From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ssh: add `programs.ssh.hosts` to specify `Host ...` defintions
Date: Tue, 13 Oct 2026 20:47:33 +0000
Message-ID: <570368.rc4263846624@nixpkgs.nixlore.dev>
In-Reply-To: <570368.rc4191030753@nixpkgs.nixlore.dev>
References: <570368@nixpkgs.nixlore.dev> <570368.rc4191030753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570368#discussion_r4263846624
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ssh.nix b/nixos/modules/programs/ssh.nix
> @@ -124,6 +134,56 @@ in
> [...]
> +        description = ''
> +          Per-host (or host-pattern) client configuration, as a list of
> +          `Host` blocks added to {file}`ssh_config`. Every attribute of a
> +          list entry besides `name` becomes a `Key Value` line inside
> +          that entry's block; boolean values are rendered as `yes`/`no`.
> +
> +          The order of the list matters, because {manpage}`ssh_config(5)`
> +          applies the *first* obtained value for each keyword.

I was thinking of an `attrsOf` submodule with an `order` option. A shared module could define:

```nix
programs.ssh.hosts = {
  server = {
    name = "server.example.org";
    order = 100;
    User = "deploy";
    Port = lib.mkDefault 22;
  };
  defaults = {
    name = "*";
    order = 1000;
    ServerAliveInterval = 60;
  };
};
```

Another module could override the port:

```nix
programs.ssh.hosts.server.Port = lib.mkForce 2222;
```

After merging and sorting by `order`, that would produce:

```sshconfig
Host server.example.org
  Port 2222
  User deploy

Host *
  ServerAliveInterval 60
```
