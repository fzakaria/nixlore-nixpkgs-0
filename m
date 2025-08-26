From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/logind: migrate to settings option
Date: Tue, 26 Aug 2025 10:13:12 +0000
Message-ID: <435407.c3223534108@nixpkgs.nixlore.dev>
In-Reply-To: <435407@nixpkgs.nixlore.dev>
References: <435407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435407#issuecomment-3223534108
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We did not retain `extraConfig` in https://github.com/NixOS/nixpkgs/pull/426692 either, so i did not assume it would be necessary. Further, jovians usage of `extraConfig` to set `HandlePowerKey` should have been replaced long ago: https://github.com/NixOS/nixpkgs/commit/520150fa895863f94cf037fdec9076b0b2a188d7 introduced the `services.logind.powerKey` option for that two years ago. I am not sure what retaining `extraConfig` would have helped if two years were not enough to migrate to the dedicated option there.

That said, yes, there is different things that did not have their dedicated options before. In those cases, retaining `extraConfig` could have helped. Is there any place where retaining obsolete `extraConfig` for backwards-compat is documented? I certainly didn't know that is something we can/should do (frankly, i disagree with letting anti-patterns live and be forgotten about).
