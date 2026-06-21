From: "sjcobb2022" <sjcobb2022@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/apparmor: fix lsm loading order
Date: Sun, 21 Jun 2026 11:21:42 +0000
Message-ID: <533428.c4761779778@nixpkgs.nixlore.dev>
In-Reply-To: <533428@nixpkgs.nixlore.dev>
References: <533428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533428#issuecomment-4761779778
X-GitHub-Login: sjcobb2022
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can confirm the `(lib.mkAfter ["bpf"]) ` fix, and to me that sounds like it'd be more appropriate. But will wait for Ross to take a look.

It is purely an assumption that SElinux would behave the same, since it is regression in BPF. I am unsure if it would actually affect SELinux at all.

I feel like it is a safe assumption to unconditionally load it last though.

It could also be that apparmor is a stink and just isn't handling lsm stacking properly.
