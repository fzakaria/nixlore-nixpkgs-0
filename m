From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] various: move to `pkgs/by-name`
Date: Tue, 20 Jan 2026 20:31:41 +0000
Message-ID: <480855.c3774813810@nixpkgs.nixlore.dev>
In-Reply-To: <480855@nixpkgs.nixlore.dev>
References: <480855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480855#issuecomment-3774813810
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > What's the rule of thumb for versioned packages? Some of them are using underscores like [gssdp_1](https://github.com/NixOS/nixpkgs/pull/480855/commits/861ab45210a25bd6d42c372f0e20c462e4f61cfa) and some of them don't separate it like [gtkmm2](https://github.com/NixOS/nixpkgs/pull/480855/commits/3d308f15a41d2e18d737eb5716c7666e7aa74d3b).
> 
> I don't really know, but `pkgs/README.md`
> 
> https://github.com/NixOS/nixpkgs/blob/8ac1135b7c383de879de632188838c0b26adf17c/pkgs/README.md?plain=1#L450-L458
> 
> uses the underscores as example, so when I rename packages I try to use that system
> 
> > When should we keep an "alias" for a default version? For example we keep [hamlib = hamlib_3](https://github.com/NixOS/nixpkgs/pull/480855/commits/f35d695383f39475c7b29454a8aea5ea1b0243c1), but we make a warning that gocanvas_1 should be used instead of gocanvas in [469032e](https://github.com/NixOS/nixpkgs/commit/469032e3a92548141bfa22339bdc04ef97bef3ca).
> 
> I removed the `goocanvas = goocanvas_1` because i found it wrong that the "default" version should be the severely outdated and deprecated `goocanvas_1`. I don't think I can just make `goocanvas = goocanvas_3` because they are not compatible.

Thanks, that makes sense :)
(And I assume you didn't want to do extra refactoring for other versioned packages that didn't have an underscore before the version, as it's not the goal of this PR.)
