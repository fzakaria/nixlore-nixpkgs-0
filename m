From: "N4CH723HR3R" <N4CH723HR3R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-continuwuity: 0.5.1 -> 0.5.2
Date: Sat, 10 Jan 2026 22:33:08 +0000
Message-ID: <478759.c3733632692@nixpkgs.nixlore.dev>
In-Reply-To: <478759@nixpkgs.nixlore.dev>
References: <478759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478759#issuecomment-3733632692
X-GitHub-Login: N4CH723HR3R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This would be a good time to also update `buildFeatures` to match upstream and to fix #474916
> 
> im currently in talks with the devs if the custom rocksdb is needed. if not it might be possible to remove the whole thing, after which we could just use the default features

so after some discussion it seems that rocksdb has a bug that upstream doesnt fix which is why they maintain their own version.

@nyabinary
#474916 would probably be resolved by just using the default flags which would include io_uring (which in turn would break darwin). i doubt that anybody runs continuwuity on darwin though. i also dont know how much the "systemd" buildFeature is compatible with darwin.
