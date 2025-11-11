From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kubernetes: invalid IPv6 host
Date: Tue, 11 Nov 2025 06:22:51 +0000
Message-ID: <456143.c3515174103@nixpkgs.nixlore.dev>
In-Reply-To: <456143@nixpkgs.nixlore.dev>
References: <456143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456143#issuecomment-3515174103
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following the discussion upstream wrt. eg. Fedora packaging, it seems that upstream believes we really should be pinning the exact patch release of go for the kubernetes build. This adds a whole new go/buildGoModule to garden and maintain in nixpkgs which isn't super tempting, but on the other hand, these failures are very real and potentially really dangerous.

We could also prioritize tests (as suggested earlier in this thread) and hopefully patch kubernetes to _cope_ with our version discrepance.

@NixOS/kubernetes  Do you have an opinion either way? I can implement it.

@NixOS/golang You probably have an opinion here as well. If you were to accept the kubernetes-golang option, I would suggest buildGoModuleKubernetes (or something like that, rather than buildGo1246Module)
