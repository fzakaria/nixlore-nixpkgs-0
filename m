From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups: add `doc` output
Date: Wed, 26 Aug 2026 05:33:10 +0000
Message-ID: <530544.c5421052562@nixpkgs.nixlore.dev>
In-Reply-To: <530544@nixpkgs.nixlore.dev>
References: <530544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530544#issuecomment-5421052562
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, this broke things.  `curl --fail http://localhost:631/` used to pass, now it returns 404.  Locally you can verify by building e.g. `nixosTests.printing-service` on the current nixpkgs master and with this change reverted (not a huge rebuild for that case).  Hydra's logs: https://hydra.nixos.org/build/343281877/step/13/log

At a glance, the new `cups.doc` probably contains web assets meant to be served, so I suggest simple revert.
