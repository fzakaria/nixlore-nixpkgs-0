From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.openssh: use notify-reload for sshd
Date: Fri, 25 Jul 2025 16:24:15 +0000
Message-ID: <427620.c3119182215@nixpkgs.nixlore.dev>
In-Reply-To: <427620@nixpkgs.nixlore.dev>
References: <427620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427620#issuecomment-3119182215
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > We should probably also add this to `sshd@.service`, otherwise looks good to me :)
> 
> Ubuntu has `sshd.service` as `Type=notify` but `sshd@.service` as `Type=simple`.

Ubuntu is right.
`sshd.service` is a long-running service answering all incoming ssh connections, and the admin might want it to reload its config file from time to time.
In contrast, `sshd@.service` is only started per-connection by systemd, and each instance serves only one session.  I'm not sure if `Type=notify` is even supported for socket-activated units, but it's likely not useful.
So in essence: `sshd@.service` should not be modified in this regard.
