From: "nick-disiere" <nick-disiere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnupg: agent broken regression from 25.05 to 25.11
Date: Sat, 13 Dec 2025 18:03:18 +0000
Message-ID: <465993.c3649671356@nixpkgs.nixlore.dev>
In-Reply-To: <465993@nixpkgs.nixlore.dev>
References: <465993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465993#issuecomment-3649671356
X-GitHub-Login: nick-disiere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll take a stab at explaining this one. The block 

`
environment.extraInit = mkIf cfg.agent.enableSSHSupport ''
  if [ -z "$SSH_AUTH_SOCK" ]; then
    export SSH_AUTH_SOCK=$(${cfg.package}/bin/gpgconf --list-dirs agent-ssh-socket)
  fi
'';
`

fails to evaluate in set-environment because SSH_AUTH_SOCK is already set by services.gnome.gcr-ssh-agent, which is enabled by default if services.gnome.gnome-keyring.enable is set. 

This is at least undocumented behavior in the sense that the release notes state that: 

>gnome-keyring no longer ships with an SSH agent anymore because it has been deprecated upstream. 
>You should use gcr_4 instead, which provides the same features. 
>More information on why this was done can be found on [the relevant GCR upstream PR](https://gitlab.gnome.org/GNOME/gcr/-/merge_requests/67).

In my opinion, this is _incorrect_ behavior in that simply setting services.gnome.gnome-keyring.enable = true will cause both the gcr and the gcr_4 package to be installed. This does not replicate the pre-25.11 behavior. I had to reboot after setting 

`
services.gnome.gnome-keyring.enable = true;
services.gnome.gcr-ssh-agent.enable = false;
`

likely because of the inconsistencies enabling both packages causes. After setting those options and rebooting, the gnupg ssh sock was set as expected. My recommendation would be to set https://github.com/NixOS/nixpkgs/blob/09eb77e94fa25202af8f3e81ddc7353d9970ac1b/nixos/modules/services/desktops/gnome/gcr-ssh-agent.nix#L22 to false
