From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh: avoid IFD when using programs.ssh.knownHostsFiles
Date: Mon, 24 Jul 2023 09:12:05 +0000
Message-ID: <245045.rc1271971536@nixpkgs.nixlore.dev>
In-Reply-To: <245045.rc1271573238@nixpkgs.nixlore.dev>
References: <245045@nixpkgs.nixlore.dev> <245045.rc1271573238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245045#discussion_r1271971536
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ssh.nix b/nixos/modules/programs/ssh.nix
> @@ -27,7 +27,7 @@ let
>      )) + "\n";
>  
>    knownHostsFiles = [ "/etc/ssh/ssh_known_hosts" ]
> -    ++ map pkgs.copyPathToStore cfg.knownHostsFiles;
> +    ++ map (f: "${f}") cfg.knownHostsFiles;

Hmm, right. The proposed behaviour is in line with all other nixos options though, where we have the escape hatch of passing a path in a string when the file should not be copied to the nix store and we really want the given path to be included verbatim.

This is the only place in nixos where `copyPathToStore` is used, nowhere else do we have the same semantics.

So yeah, the question is whether we want to clean this up, or instead introduce a precedent of having two different options for including files with different behaviour.

The proposed option is strictly more powerful since you can still manually call `copyPathToStore` if that's really what you want (but it's only useful for absolute paths, which should be discouraged anyway).
For the usual use-case of passing either relative paths or derivations, the behaviour stays the same (minus the unnecessary IFD).
