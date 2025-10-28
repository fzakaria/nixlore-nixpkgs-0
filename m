From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nfs-client: add dns_resolver entry to request-key.conf
Date: Tue, 28 Oct 2025 22:34:15 +0000
Message-ID: <455207.c3458829551@nixpkgs.nixlore.dev>
In-Reply-To: <455207@nixpkgs.nixlore.dev>
References: <455207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455207#issuecomment-3458829551
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a little digging, here is another take:
There are a bunch of kernel modules that make use of the request-key mechanism, mostly network file systems and related things. We should thus not take over the top-level file `/etc/request-key.conf` within the NFS module (at the moment it is the only module that set some request-key config).
Ideally we would have something more general such as `environment.request-key.*`. Not sure what the right location/naming would be. But one could create config entries for debugging etc. as recommended [here](https://man7.org/linux/man-pages/man5/request-key.conf.5.html)

The `dns_resolver` module is [used by AFS, NFS, CEPH, CIFS/SMB](https://github.com/search?q=repo%3Atorvalds%2Flinux%20dns_query&type=code) and could reside in the top-level file.

The cheap solution for now could be to have the `dns_resolver` and `id_mapper` in `request-key.d/*.conf` instead of `request-key.conf`. That at least avoids potential conflicts in custom NixOS user configurations.
I [tested this mechanism](https://github.com/markuskowa/nix-system/blob/master/tests/nfs-ref.nix) and it works (thanks to the patch?).
