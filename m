From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] getdp: 3.6.0 -> 3.6.0-unstable-2025-10-25, gmsh: 4.14.0 -> 4.15.0, adopt
Date: Wed, 05 Nov 2025 05:46:29 +0000
Message-ID: <458308.c3489476032@nixpkgs.nixlore.dev>
In-Reply-To: <458308@nixpkgs.nixlore.dev>
References: <458308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458308#issuecomment-3489476032
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @LordGrimmauld, I won't let that demotivate me and I will finish what I started.

Regarding versioning, AFAIK `getdp` have two versions:

- stable: 3.5.0
- development: 4.0.0

The development version used to be 3.6.0, but the source.tgz no longer exists. It can be fetched from the GitLab repository if decided that is better, there are no tags or releases for development version but the code mention the versions 3.6.0 and 4.0.0:
https://gitlab.onelab.info/getdp/getdp/-/blob/a8257d76e373d202987de6af57c5a42f6f22e7d8/doc/texinfo/version.texi

The reference manual also keeps track of the versions:

- [GetDP 3.5.0](https://getdp.info/doc/texinfo/getdp.html)
- [GetDP 4.0.0 (development version)](https://getdp.info/dev/doc/texinfo/getdp.html)

If there is any reason/use case to keep stable we could provide both stable and development versions through this package as it should be trivial, my only worry would be naming.

I'm also still looking into which features needs some changes in the package, for example Gmsh (which is also unmaintained) is enabled by default but the package seems to have trouble linking to it as-is and I'm still not sure which is the best way to do it in the package (looks like that is an upstream [issue](https://gitlab.onelab.info/getdp/getdp/-/issues/153)).
