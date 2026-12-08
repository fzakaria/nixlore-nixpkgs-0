From: "BlackCorsair" <BlackCorsair@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] localsend: fix missing libz.so.1 at runtime
Date: Tue, 08 Dec 2026 23:50:27 +0000
Message-ID: <599633.c7535078349@nixpkgs.nixlore.dev>
In-Reply-To: <599633@nixpkgs.nixlore.dev>
References: <599633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599633#issuecomment-7535078349
X-GitHub-Login: BlackCorsair
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, didn't saw that. It seems like unstable is behind that change, so that's why I was still getting the error.

Thanks for the work! This can be closed then, I'll wait for unstable to get updated.

I did use this in my packages to get it working for now:
```
    (symlinkJoin {
      name = "localsend";
      paths = [ localsend ];
      nativeBuildInputs = [ makeWrapper ];
      postBuild = ''
      wrapProgram $out/bin/localsend_app \
      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ zlib ]}"
      '';
    })
```
