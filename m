From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh: avoid IFD when using programs.ssh.knownHostsFiles
Date: Sat, 06 Jan 2024 20:14:31 +0000
Message-ID: <245045.rc1443848554@nixpkgs.nixlore.dev>
In-Reply-To: <245045.patch.facbb35b371e@nixpkgs.nixlore.dev>
References: <245045@nixpkgs.nixlore.dev> <245045.patch.facbb35b371e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245045#discussion_r1443848554
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ssh.nix b/nixos/modules/programs/ssh.nix
> @@ -27,6 +27,7 @@ let
>      )) + "\n";
>  
>    knownHostsFiles = [ "/etc/ssh/ssh_known_hosts" ]
> +    ++ map toString cfg.knownHostsPaths

```suggestion
    ++ map (p: "${p}") cfg.knownHostsPaths
```

This way it works correctly for path values, such as

```nix
knownHostsPaths = [
  ./known_hosts
];
```

Otherwise you might end up with paths like
```
GlobalKnownHostsFile /home/alice/src/config/foo/known_hosts
```
which won't be readable by other users, and won't be hermetic, impossible to deploy remotelyk, roll back, etc.
