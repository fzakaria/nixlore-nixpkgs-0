From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: arrow 19 compilation fix with protobuf 30; snappy: restore of RTTI patch
Date: Sun, 27 Jul 2025 21:02:54 +0000
Message-ID: <427905.c3124725970@nixpkgs.nixlore.dev>
In-Reply-To: <427905@nixpkgs.nixlore.dev>
References: <427905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427905#issuecomment-3124725970
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also think it's not a big thing to carry that CMake-only patch perpetually: Red Hat can have their dislike for static linking and Google can have a dislike for `dlopen()`; adjusting that on our side is OK in my opinion, if the changes stay indeed a 2-line `CMakeLists.txt` diff.

@benaryorg I think the added comment
```
    # While the patch was rejected upstream, it does not make it any less necessary to carry forward.
    # ==> lack of RTTI *breaks* Ceph (and others) <==
```
is very good and makes the story clear.
