From: "twz123" <twz123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k0s: init at 1.35.2+k0s.0
Date: Wed, 14 Jan 2026 08:46:55 +0000
Message-ID: <479140.c3748453904@nixpkgs.nixlore.dev>
In-Reply-To: <479140@nixpkgs.nixlore.dev>
References: <479140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479140#issuecomment-3748453904
X-GitHub-Login: twz123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the point is that we can probably simply compile k0s without embedded binaries, dynamically linked. You can set the MAKEFLAGS to something like `DOCKER='' EMBEDDED_BINS_BUILDMODE=none BUILD_GO_LDFLAGS_EXTRA=''`.

We then need to add a wrapper that puts all the usually embedded binaries into k0s's PATH. All the Kubernetes binaries, konnectivity, containerd, runc, kine, etcd, keepalived, iptables+friends, mount, in the versions that align with k0s's version, i.e. k0s 1.34.3 _obviously_ expects Kubernetes 1.34.3. Similar more or less hard version dependencies exist for the other components.

Another approach would be to just do nothing about the dependencies at all, and just leave it at that. We then would delegate all of this dependency juggling into some NixOS module of sorts. But without the proper dependencies in place, the k0s executable itself is pretty much useless.
