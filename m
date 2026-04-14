From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces: don't write net.ipv4.conf.all.forwarding=0
Date: Tue, 14 Apr 2026 09:59:01 +0000
Message-ID: <509648.c4243007051@nixpkgs.nixlore.dev>
In-Reply-To: <509648@nixpkgs.nixlore.dev>
References: <509648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509648#issuecomment-4243007051
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we might do both, but it definitely feels better to not explicitly turn off forwarding here to avoid surprises 

Yeah, I don't really have an issue with your solution, it's just that it's a bit unusual to not write the default option and assume it matches what "upstream" think it is. In this case it's likely never going to change, so it should be fine.

Anyway, I think the root problem is that there are two options that ultimately conflict with each other. So, the ideal solution would be to prevent the conflict to begin with. What do you think of adding an assertion or warning that makes sure that
`IPv4Forwarding` and `ip_forward` (if they're defined) match for a given interface?
