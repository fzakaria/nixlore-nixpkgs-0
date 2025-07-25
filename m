From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ceph
Date: Fri, 25 Jul 2025 23:38:32 +0000
Message-ID: <426401.c3120686937@nixpkgs.nixlore.dev>
In-Reply-To: <426401@nixpkgs.nixlore.dev>
References: <426401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426401#issuecomment-3120686937
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Either CMake is some hacky stuff that doesn't really work as advertised, or nixpkgs causes that:

Even when I write `find_package(snappy 1.2.1 EXACT REQUIRED)`, the output is:

```
-- Found snappy: /nix/store/zpq19iaf3myr4p8m1vjb7yqq2lmk36a1-snappy-1.2.2/lib/libsnappy.so (Required is exact version "1.2.1")
```

What's the point of printing that an exact version is required, when it then continues with the wrong one?

In 2025 can we still not get exact equality just working? It is frustrating.

I filed that here: https://gitlab.kitware.com/cmake/cmake/-/issues/27095
