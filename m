From: "Takishima" <Takishima@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinocchio, python3Packages.pinocchio: honour casadiSupport and collisionSupport
Date: Fri, 20 Nov 2026 21:21:36 +0000
Message-ID: <590967.c7050923256@nixpkgs.nixlore.dev>
In-Reply-To: <590967@nixpkgs.nixlore.dev>
References: <590967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590967#issuecomment-7050923256
X-GitHub-Login: Takishima
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like there’s a bug in alligator, which makes nixpkgs-review fail. The issue seems to be around this:
```
  finite_difference_impl(const xyz::polymorphic<Manifold> &space,
                         xyz::polymorphic<U> func, const Scalar fd_eps)
      : space_(space)
      , func_(std::move(func))
      , fd_eps(fd_eps)
      , nx1(space->nx())
      , nx2(space->nx()) {}      // nu is never set
```
