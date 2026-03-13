From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 259.3 -> 259.5
Date: Fri, 13 Mar 2026 10:27:59 +0000
Message-ID: <499420.c4054126818@nixpkgs.nixlore.dev>
In-Reply-To: <499420@nixpkgs.nixlore.dev>
References: <499420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499420#issuecomment-4054126818
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is an upstream systemd regression, I'm looking into it. 

Seems like this is caused by https://github.com/systemd/systemd/pull/41001 which now errors on things like our buildscripts that are in the environment.

We could use structured attrs to circumvent this, but probably better would be for systemd to just ignore invalid properties and not skip the device completely. I'll try to come up with a patch.
