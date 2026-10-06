From: "scd31" <scd31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-rebuild-ng: don't reexec when target system and host system don't match
Date: Tue, 06 Oct 2026 13:00:29 +0000
Message-ID: <570837.c6016809898@nixpkgs.nixlore.dev>
In-Reply-To: <570837@nixpkgs.nixlore.dev>
References: <570837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570837#issuecomment-6016809898
X-GitHub-Login: scd31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thiagokokada Just to be clear, are you saying we should bail out of reexec on failure but still allow the rebuild to happen?

The cross compilation is pretty standard, I think. I'm just doing this:

```
  nixpkgs.buildPlatform = "x86_64-linux";
  nixpkgs.hostPlatform = "armv7l-linux";
```

I think this is the core error:
> error: getting working directory status: could not read directory '/home/sophie/$redacted': Value too large for defined data type (libgit2 error code = 2)

Which I believe is from 64 bit values in the filesystem(?) you probably know more than I do.
