From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use systemdLibs for DNS, VPN and network servers
Date: Fri, 27 Nov 2026 09:28:12 +0000
Message-ID: <569812.c7214717672@nixpkgs.nixlore.dev>
In-Reply-To: <569812@nixpkgs.nixlore.dev>
References: <569812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569812#issuecomment-7214717672
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not convinced that this is an improvement in all these cases.  Say for `knot-dns` (which I maintain and haven't been pinged): the primary use case is to run it as a service, i.e. the full systemd will be on the system &ndash; and now you add another build of systemd libs into the closure as well, making the whole thing larger than before.  (if only these two systemd derivations shared the shared parts...)

Also, openvpn can't now find `systemd-ask-password`, so for some users (including myself) it won't work anymore.
