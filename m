From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/qbittorrent: nonempty `serverConfig` silently triggers legacy default mode
Date: Sun, 10 May 2026 08:24:39 +0000
Message-ID: <516998.c4414831019@nixpkgs.nixlore.dev>
In-Reply-To: <516998@nixpkgs.nixlore.dev>
References: <516998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516998#issuecomment-4414831019
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @fsnkty. I went ahead with my own PR #518616 that should address the bug. 

Quick heads-up that the implementation differs from the `lib.mkDefault` shape we'd discussed. That pattern hits a self-referential `mkIf` infinite recursion at evaluation. The PR seeds via `lib.recursiveUpdate` at `configFile` generation instead, which sidesteps the module-merge cycle.
