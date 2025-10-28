From: "posch" <posch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nfs-client: add dns_resolver entry to request-key.conf
Date: Tue, 28 Oct 2025 14:35:34 +0000
Message-ID: <455207.c3456824395@nixpkgs.nixlore.dev>
In-Reply-To: <455207@nixpkgs.nixlore.dev>
References: <455207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455207#issuecomment-3456824395
X-GitHub-Login: posch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Markus,

1.

it seems there was a plan for additional config in the original commit of the request-key file (nixpkgs commit b1c10bc8b225beec0752f1b96acfa38a5f95cc92). It suggests that /etc/request-key.d could be used, once upstream has applied some patch.  I had a short look, but the commit log https://git.kernel.org/pub/scm/linux/kernel/git/dhowells/keyutils.git/log/ doesn't mention symlinks. Maybe the patch never got applied.

Still, I managed to create a file in /etc/request-key.d with:
```
  environment.etc."request-key.d/dns.conf" = {
    text = "create dns_resolver * * ${pkgs.keyutils}/bin/key.dns_resolver %k";
  };
```

Would this already be working?


2.

If there is still need to change request-key.conf, I'd prefer an option that allows users to replace or extend the default config. It seems other distros have other default configs, so you're likely not the last one who needs a change. Not sure how NFS-specific this config is, so "services.nfs.request-key" may not be the best place.
