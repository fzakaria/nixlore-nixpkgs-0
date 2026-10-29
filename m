From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coin3d: add required library dependencies (GLU, FreeType, and Fontconfig)
Date: Thu, 29 Oct 2026 21:57:18 +0000
Message-ID: <580217.c6509259152@nixpkgs.nixlore.dev>
In-Reply-To: <580217@nixpkgs.nixlore.dev>
References: <580217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580217#issuecomment-6509259152
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mean any consumer of `coin3d` will run into similar issues. For glu, coin has this logic for example:
https://github.com/coin3d/coin/blob/cd6377b1c796522ec18ef0e4cbc2240bb8a83c25/src/glue/GLUWrapper.cpp#L384-L391
What we could do is add `${lib.getLib libGLU}/lib/libGLU.so` in via patch as a possible lib name, then it'd automatically work for all consumers of coin3d. Similar for the other two env vars.

(A patch is probably the wrong approach, `rpath` could be preferable if that works)
