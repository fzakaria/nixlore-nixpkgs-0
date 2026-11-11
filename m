From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Improve chicken and egg cross compilation
Date: Wed, 11 Nov 2026 14:16:20 +0000
Message-ID: <571984.c6798210290@nixpkgs.nixlore.dev>
In-Reply-To: <571984@nixpkgs.nixlore.dev>
References: <571984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571984#issuecomment-6798210290
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jmbaur what was causing the darwin build failures.  I understand if things were broken in cross-builds, but the PR title and description make it sounds like non-cross builds would be unchanged.

For example:

```
    # libchicken is given an @rpath install name below, which csc links eggs
    # against, so they need an rpath to find it.
    "LINKER_OPTIONS=-headerpad_max_install_names -Wl,-rpath,$(lib)/lib"
```

I just want to get an idea of the problems we should be looking out for.  Was this due to the output changes?
