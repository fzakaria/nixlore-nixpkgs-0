From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gradle: use cacert for the google-api-client trust store
Date: Tue, 27 Oct 2026 07:36:35 +0000
Message-ID: <576575.c6436354871@nixpkgs.nixlore.dev>
In-Reply-To: <576575@nixpkgs.nixlore.dev>
References: <576575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576575#issuecomment-6436354871
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If the plan is to have the NixOS cacert store injected, I think this is fine. If we just want to fix the references security issues, replacing the google-api jar with a more recent one that has a fixes itself would be preferable in my opinion.

AFAIK, the idea is that for the next security issues where we need to quickly update CA root certs, we can simply bump our cacerts package and have it rebuild all the packages that have built-in CA certs automatically, instead of needing a tracking issue and individual PRs for every such package.
