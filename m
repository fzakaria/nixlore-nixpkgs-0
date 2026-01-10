From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-continuwuity: 0.5.1 -> 0.5.2
Date: Sat, 10 Jan 2026 23:43:50 +0000
Message-ID: <478759.c3733688017@nixpkgs.nixlore.dev>
In-Reply-To: <478759@nixpkgs.nixlore.dev>
References: <478759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478759#issuecomment-3733688017
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > > > This would be a good time to also update `buildFeatures` to match upstream and to fix #474916
> > > > 
> > > > 
> > > > im currently in talks with the devs if the custom rocksdb is needed. if not it might be possible to remove the whole thing, after which we could just use the default features
> > > 
> > > 
> > > so after some discussion it seems that rocksdb has a bug that upstream doesnt fix which is why they maintain their own version.
> > > @nyabinary #474916 would probably be resolved by just using the default flags which would include io_uring (which in turn would break darwin). i doubt that anybody runs continuwuity on darwin though. i also dont know how much the "systemd" buildFeature is compatible with darwin.
> > 
> > 
> > Well yeah the main reason I made io_uring optional though is that some people would rather not have it, whether for security reasons or whatever. Is there any other way to keep it but updated the flags?
> 
> yeah we can keep the features being non-default but that would cause an increased maintenance burden keeping up with the upstream. for example now with ldap, later with oidc, adminAPI, ...
> 
> if anyone wants to disable io_uring they should probably **use systemd hardening anyway and use overrideAttrs.** io_uring is a bad thing security wise **not because programs get more vulnerable from it**, from what i know, **but because the kernel has a way larger attack surface when having io_uring enabled**. so changing kernel params and stuff in that case would probably be the best idea.

fair you can change it in that case, just wish there was a better way to do it :p
