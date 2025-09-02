From: "dsg22" <dsg22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nfs-ganesha: Build with Ceph and DBus support
Date: Tue, 02 Sep 2025 15:53:00 +0000
Message-ID: <432492.c3245913118@nixpkgs.nixlore.dev>
In-Reply-To: <432492@nixpkgs.nixlore.dev>
References: <432492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432492#issuecomment-3245913118
X-GitHub-Login: dsg22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suggest moving the V7.0 update to a separate PR. I have tried to update nfs-ganesha myself to V7.0 and there are some complications in building it w/o the monitoring as it also needs `prometheus-cpp-lite` for monitoring, which is not yet packaged (and it does not build with monitoring turned off).

It's strange, I have a nfs-ganesha 7.0 version with prometheus support (tested working) in my nix store, so it definitely got built. prometheus-cpp-lite is the reason I added `fetchSubmodules` in the earlier version, as it's a submodule of ntirpc. But now I just get build errors.

Anyway, I agree the 7.0 change is premature. Looking at the issue tracker there are more people having build issues related to the new monitoring support. I'll wait until that settles down, maybe work with upstream on getting the build fixed if I have time. In the meantime, I've updated this PR with just the Ceph and DBus changes.
