From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.torch: 2.7.1 -> 2.8.0
Date: Fri, 29 Aug 2025 21:50:15 +0000
Message-ID: <431973.c3238364644@nixpkgs.nixlore.dev>
In-Reply-To: <431973@nixpkgs.nixlore.dev>
References: <431973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431973#issuecomment-3238364644
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why exactly?

@NickCao I think what's happening is that clr propagates rocminfo which propagates python3 which is ending up as python3.13 because rocmPackages aren't part of the python package set.

rocminfo probably needs this dropped: https://github.com/NixOS/nixpkgs/blame/2a54616c742ed35e28b1e599b528c4ead690af7f/pkgs/development/rocm-modules/6/rocminfo/default.nix#L39 - but might need more patching on top of that and will trigger rebuilds of the entire ROCm package set which includes CK and takes 5ever to review run.

Could try to fix it in this PR but the root cause been messed up for 3 years and is only breaking 3.12 torchWithRocm so I think addressing it in a followup PR is fine.
