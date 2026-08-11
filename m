From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n8n: 2.32.6 -> 2.33.7
Date: Tue, 11 Aug 2026 07:39:03 +0000
Message-ID: <551097.c5250370918@nixpkgs.nixlore.dev>
In-Reply-To: <551097@nixpkgs.nixlore.dev>
References: <551097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551097#issuecomment-5250370918
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wrbbz
The default is `if runnersCfg.enable then "external" else "internal";` and 
https://github.com/NixOS/nixpkgs/blob/591ba54809343c664976927590c21a9cd7f0b5dc/nixos/tests/n8n.nix#L36 

so it should be "external". and 
https://github.com/NixOS/nixpkgs/blob/591ba54809343c664976927590c21a9cd7f0b5dc/nixos/tests/n8n.nix#L85

asserts it is indeed external. 

Also I found n8n-io/n8n#25544 (Closed because of stale not solved). So maybe that cased the exception I actually uses external one but also tries to spawn internal one. If this is the root cause, I am okay with leaving it as is.
