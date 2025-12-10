From: "LaurenceJJones" <LaurenceJJones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/crowdsec: cscli: no config file
Date: Wed, 10 Dec 2025 14:30:28 +0000
Message-ID: <469519.c3637362136@nixpkgs.nixlore.dev>
In-Reply-To: <469519@nixpkgs.nixlore.dev>
References: <469519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469519#issuecomment-3637362136
X-GitHub-Login: LaurenceJJones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not a maintainer but from CrowdSec just throwing some 2 cents in:

The reason `cscli` throws that errors finding the file is because if the user doesnt provide a `-c` flag we default to finding it in our default location which is `/etc/crowdsec`. Unless they symlink that file to the actual store location this would be difficult to make magically happen, (my knowledge of nixos is quite slim) but if nixos builds the crowdsec binary upon installation we could provide a build flag override to switch the "default location"

> Also a question: why is there prometheus enabled?

Prometheus is enabled by default to allow the use of `cscli metrics` it where we expose metrics from crowdsec to be able to show you within that command. You can disable it if you dont care, but just note `cscli metrics` will not be usable.
