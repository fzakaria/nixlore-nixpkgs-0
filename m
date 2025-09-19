From: "gammieduncan" <gammieduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: patch for issue #434096
Date: Fri, 19 Sep 2025 18:53:16 +0000
Message-ID: <442479.c3313413991@nixpkgs.nixlore.dev>
In-Reply-To: <442479@nixpkgs.nixlore.dev>
References: <442479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442479#issuecomment-3313413991
X-GitHub-Login: gammieduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like these two jobs timed out after 60 minutes:

- PR / Build / aarch64-linux: shell, docs (pull_request_target)
- PR / Build / x86_64-linux: shell, docs, lib, tarball (pull_request_target)

It could be because I made changes to the python setup hook, so it's rebuilding a bunch of things, I'm not sure if that's much longer than expected though. I don't see any errors in the build. We could rerun, but I'd also like input on if the changes were a) necessary for this issue, or b) if the build is taking longer than expected.

@ConnorBaker or @SomeoneSerge looks like I'd need a trusted maintainer to warm the cache to get past these timeout issues, could one of you comment with the ofborg commands? I think all I'd need would be:

```
@ofborg build nixpkgs-manual
@ofborg build nixos/release.nix:manualHTML.aarch64-linux
@ofborg build nixos/release.nix:manualHTML.x86_64-linux
```
