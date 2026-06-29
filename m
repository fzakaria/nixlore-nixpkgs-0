From: "eccgecko" <eccgecko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor sprint
Date: Mon, 29 Jun 2026 15:55:58 +0000
Message-ID: <535319.c4834480298@nixpkgs.nixlore.dev>
In-Reply-To: <535319@nixpkgs.nixlore.dev>
References: <535319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535319#issuecomment-4834480298
X-GitHub-Login: eccgecko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > which NixOS does on every boot and every new activation/switch.
>
> https://camo.githubusercontent.com/6696125afb5e89d90476223d05d247438aec3e15e06755e969ad7fdd7b94ef25/68747470733a2f2f656d6f6a69732e746f726e61786f372e64652f6772752d686f6c642d75702e706e67 hold up. I thought that this would only happen if the user calls this manually https://camo.githubusercontent.com/32a781679b47ee55ca4db524adebb76c07d9a0e34a355239718aa019e0b4918c/68747470733a2f2f656d6f6a69732e746f726e61786f372e64652f636f6e6365726e65645f66726f67652e706e67
>
> In that case: Yeah, I think `d` would be better then.

Yeah I am not certain either so think this needs confirming.

But going off the systemd-tmpfiles man page:

> `--remove`
           If this command is passed, the contents of directories marked with D or R, and files or directories themselves marked with r or R are removed unless an exclusive or shared BSD lock is taken on them (see flock(2)).

And `❯ systemctl cat systemd-tmpfiles-setup.service` which runs on every boot:
```
...
[Service]
Type=oneshot
RemainAfterExit=yes
ExecStart=systemd-tmpfiles --create --remove --boot --exclude-prefix=/dev
...
```
