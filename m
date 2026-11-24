From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gcr-ssh-agent: fix usage over ssh
Date: Tue, 24 Nov 2026 21:01:34 +0000
Message-ID: <592697.c7144375221@nixpkgs.nixlore.dev>
In-Reply-To: <592697@nixpkgs.nixlore.dev>
References: <592697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592697#issuecomment-7144375221
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fact that `ssh-add -l` listed my key did not mean everything works:

```
$ journalctl --user -u gcr-ssh-agent.service -b
Nov 24 21:44:49 htpc systemd[4886]: Started GCR ssh-agent wrapper.
Nov 24 21:58:46 htpc gcr-ssh-agent[4900]: couldn't prompt for password: GDBus.Error:org.freedesktop.DBus.Error.NameHasNoOwner: Could not activate remote peer 'org.gnome.keyring.SystemPrompter': unit failed
Nov 24 21:58:46 htpc gcr-ssh-agent[4900]: the /nix/store/0dm1lgbfbv3hx6qpsjfflnkhjnj1ha5i-openssh-10.6p2/bin/ssh-add command failed: Child process exited with code 1
```
