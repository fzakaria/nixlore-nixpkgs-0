From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gcr-ssh-agent: fix usage over ssh
Date: Tue, 24 Nov 2026 21:49:47 +0000
Message-ID: <592697.c7145443382@nixpkgs.nixlore.dev>
In-Reply-To: <592697@nixpkgs.nixlore.dev>
References: <592697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592697#issuecomment-7145443382
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems gcr-ssh-agent only works with graphical passphrase prompts? This is what happens ("cannot open display") when I try to use the agent/keys over ssh (follow up on the dbus issue mentioned [here](https://github.com/NixOS/nixpkgs/pull/592697#issuecomment-7144375221)):

```
$ journalctl --user -b -u 'dbus-:1.1-org.gnome.keyring.SystemPrompter@*'
Nov 24 21:58:46 htpc systemd[4886]: Started dbus-:1.1-org.gnome.keyring.SystemPrompter@0.service.
Nov 24 21:58:46 htpc gcr-prompter[21127]: cannot open display: 
Nov 24 21:58:46 htpc systemd[4886]: dbus-:1.1-org.gnome.keyring.SystemPrompter@0.service: Main process exited, code=exited, status=1/FAILURE
Nov 24 21:58:46 htpc systemd[4886]: dbus-:1.1-org.gnome.keyring.SystemPrompter@0.service: Failed with result 'exit-code'.
```
