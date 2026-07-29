From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnupg, nixos/gnupg: refactor, use upstream units
Date: Wed, 29 Jul 2026 06:51:50 +0000
Message-ID: <546974.rc3671706736@nixpkgs.nixlore.dev>
In-Reply-To: <546974.patch.20d8a06402f7@nixpkgs.nixlore.dev>
References: <546974@nixpkgs.nixlore.dev> <546974.patch.20d8a06402f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546974#discussion_r3671706736
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/gnupg.nix b/nixos/modules/programs/gnupg.nix
> @@ -111,100 +111,36 @@ in
> [...]
> -        Service = "gpg-agent.service";
> -        SocketMode = "0600";
> -        DirectoryMode = "0700";
> -      };
> +      # socketConfig = {
> +      #   ExecStartPre = [ "" ];
> +      #   ExecStartPost = [ "" ];
> +      # };

here's what the [patch 0020](https://gitlab.com/freepg/gnupg/-/blob/main/STABLE-BRANCH-2-4-freepg/0020-ssh-agent-emulation-under-systemd-inject-SSH_AUTH_SO.patch) adds:
```ini
[Unit]
Description=GnuPG cryptographic agent (ssh-agent emulation)
Documentation=man:gpg-agent(1) man:ssh-add(1) man:ssh-agent(1) man:ssh(1)

[Socket]
# If you change ListenStream, change the name in ExecStartPost below as well.
ListenStream=%t/gnupg/S.gpg-agent.ssh

# After creating and binding the service notify environment
# Don't get location from config file because systemd directly passes fd, overriding the config file
ExecStartPost=sh -c '[ -z "$$(gpgconf --list-options gpg-agent | awk -F: \'/^enable-ssh-support:/{print$$10}\')" ] || systemctl --user set-environment "$$@"' - "SSH_AUTH_SOCK=%t/gnupg/S.gpg-agent.ssh"

# before unbinding stop exporting that we listen to socket
ExecStopPre=sh -c '[ -z "$$(gpgconf --list-options gpg-agent | awk -F: \'/^enable-ssh-support:/{print$$10}\')" ] || systemctl --user unset-environment SSH_AUTH_SOCK'

FileDescriptorName=ssh
Service=gpg-agent.service
SocketMode=0600
DirectoryMode=0700

[Install]
WantedBy=sockets.target
```

In a NixOS module, it wasn't added: https://github.com/NixOS/nixpkgs/blob/255d738cbacb7f30ac8629e091538c4382841ac5/nixos/modules/programs/gnupg.nix#L146-L152

A couple of possible solutions:
1. disable those hooks with an empty string (or remove the patch)
2. leave them and patch the executables
