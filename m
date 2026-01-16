From: "mrdev023" <mrdev023@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k0s: init at 1.35.2+k0s.0
Date: Fri, 16 Jan 2026 08:47:40 +0000
Message-ID: <479140.c3758808776@nixpkgs.nixlore.dev>
In-Reply-To: <479140@nixpkgs.nixlore.dev>
References: <479140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479140#issuecomment-3758808776
X-GitHub-Login: mrdev023
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So the point is that we can probably simply compile k0s without embedded binaries, dynamically linked. You can set the MAKEFLAGS to something like `DOCKER='' EMBEDDED_BINS_BUILDMODE=none BUILD_GO_LDFLAGS_EXTRA=''`.

It's correct https://github.com/mrdev023/nixpkgs/blob/254150443f9b8b237ebc0075b37a5a9eb7ed26a8/pkgs/by-name/k0/k0s/package.nix#L33 ? or i need to add also the env variable in above ? I not use Makefile currently, it's okay ?.

> We then need to add a wrapper that puts all the usually embedded binaries into k0s's PATH. All the Kubernetes binaries, konnectivity, containerd, runc, kine, etcd, keepalived, iptables+friends, mount, in the versions that align with k0s's version, i.e. k0s 1.34.3 _obviously_ expects Kubernetes 1.34.3. Similar more or less hard version dependencies exist for the other components.
> 
> Another approach would be to just do nothing about the dependencies at all, and just leave it at that. We then would delegate all of this dependency juggling into some NixOS module of sorts. But without the proper dependencies in place, the k0s executable itself is pretty much useless.

Okay if i understand good, i need to add all packages manually from source and append this in buildInputs to add it on the path ?
