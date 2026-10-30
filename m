From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coin3d: add required library dependencies (GLU, FreeType, and Fontconfig)
Date: Fri, 30 Oct 2026 08:20:19 +0000
Message-ID: <580217.c6518366002@nixpkgs.nixlore.dev>
In-Reply-To: <580217@nixpkgs.nixlore.dev>
References: <580217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580217#issuecomment-6518366002
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If i had to guess, the proper way to do this (if it works!) would be something like this (in `coin3d` package):

```
env.NIX_LDFLAGS = "-rpath ${lib.makeLibraryPath [ libGLU freetype fontconfig ]}";
```

I am not quite sure how to make this darwin-stable, *maybe* just prefixing with `lib.optionalString (stdenv.hostPlatform.hasSharedLibraries && stdenv.hostPlatform.extensions.sharedLibrary == ".so")`.
