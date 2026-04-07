From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ceph: 19.2.3 -> 20.2.1
Date: Tue, 07 Apr 2026 00:35:04 +0000
Message-ID: <494583.c4195761895@nixpkgs.nixlore.dev>
In-Reply-To: <494583@nixpkgs.nixlore.dev>
References: <494583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583#issuecomment-4195761895
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Therefore, our solutions are as follows:
> 
> 1. patch the `systemd/CMakeLists.txt` file so that it checks if the `SYSTEMD_SYSTEM_UNIT_DIR` variable is defined **before** executing `pkg_get_variable(...)`
> 1. OR keep using "-DSYSTEMD_SYSTEM_UNIT_DIR" without a type

Nice find there.

I'd go with the latter option, just keep passing the parameter as-is, and handle all of that at some unspecified later point in time.
At time of writing there is just about a handful of examples in *nixpkgs* where `CMAKE_POLICY_DEFAULT_*` is touched, so I'm not exactly confident this won't have any unintended side-effects.
I'll stick a comment in the code though, just in case.
Managing to keep up with the 26.05 merge window is more important IMHO, and pushing this back means we can land a fix upstream instead.

*Edit*: this will be [obsolete by the next major version](https://github.com/ceph/ceph/commit/469d82a1f387f342797636fdfff84f570b22f928) btw
