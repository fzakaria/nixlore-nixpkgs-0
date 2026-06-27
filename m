From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.hypothesis: Fix CI=1 leaking into nix-shell invocations.
Date: Sat, 27 Jun 2026 09:13:44 +0000
Message-ID: <535822.c4816317457@nixpkgs.nixlore.dev>
In-Reply-To: <535822@nixpkgs.nixlore.dev>
References: <535822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535822#issuecomment-4816317457
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked in the latest version: https://github.com/HypothesisWorks/hypothesis/blob/v6.155.7/hypothesis/src/hypothesis/_settings.py#L390-L413

So you can replace the `CI=1` in the hook with:

- `TF_BUILD=true`
- `bamboo.buildKey=1`
- any other from the list in the link above
