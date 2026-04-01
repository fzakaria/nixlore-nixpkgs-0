From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42), redux
Date: Wed, 01 Apr 2026 10:21:36 +0000
Message-ID: <500271.c4169058082@nixpkgs.nixlore.dev>
In-Reply-To: <500271@nixpkgs.nixlore.dev>
References: <500271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500271#issuecomment-4169058082
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm only talking about the NixOS module, the stuff in the package can stay! I don't want to break what you made work for running it as a normal user.

There has to be a way to both have a store path containing only explicitly added plugins from the NixOS module that automatically triggers a restart when you change it, and also make the package usable as a normal user. 

Worst case it's something along the lines of "dovecot.withPlugins [...]" which I really don't want to have to do but we'll see about that.

Though I saw something else in your PR yesterday which I wasn't sure about the implications of and I wanted to look at more closer (your patch to the package that sets some kind of config path macro to /run/current-system/...). Because that similarly seems to me like it won't do for a normal user (especially a non-NixOS user).
