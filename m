From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: claude-code: Constant timeouts
Date: Tue, 21 Oct 2025 11:46:11 +0000
Message-ID: <453955.c3426188587@nixpkgs.nixlore.dev>
In-Reply-To: <453955@nixpkgs.nixlore.dev>
References: <453955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453955#issuecomment-3426188587
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @alvaroaleman 

That linked issue is interesting, but I don't have an idea how to debug this.

One thing that IS different on nix by default though is the two env vars we set. 

For example my current claude is `/nix/store/gkgkpbvf1rc1x9fh7j3m7rvafzhm36ri-claude-code-2.0.22/bin/claude` which contains:

```bash
#! /nix/store/cl2gkgnh26mmpka81pc2g5bzjfrili92-bash-5.3p3/bin/bash -e
export DISABLE_AUTOUPDATER='1'
unset DEV
exec -a "$0" "/nix/store/gkgkpbvf1rc1x9fh7j3m7rvafzhm36ri-claude-code-2.0.22/bin/.claude-wrapped"  "$@" 
```

Could you try to do this env manipulation and run claude without nix to see if it's related?
