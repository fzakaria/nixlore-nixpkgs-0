From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/polkit: service restarts unnecessarily
Date: Fri, 09 Oct 2026 17:21:40 +0000
Message-ID: <571880.c6085804543@nixpkgs.nixlore.dev>
In-Reply-To: <571880@nixpkgs.nixlore.dev>
References: <571880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/571880#issuecomment-6085804543
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the reason for that is right now packages can contain polkit rules with will be loaded from `/run/current-system/sw`. there is a PR https://github.com/NixOS/nixpkgs/pull/481862 to introduce a `packages` option like we have for systemd units, but that will be majorly breaking. once that is figured out we can use a more reasonable restart trigger
