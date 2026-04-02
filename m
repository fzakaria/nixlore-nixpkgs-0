From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildEnv: use structured attributes and support `<pkg>.overrideAttrs`
Date: Thu, 02 Apr 2026 16:33:43 +0000
Message-ID: <434815.c4179055101@nixpkgs.nixlore.dev>
In-Reply-To: <434815@nixpkgs.nixlore.dev>
References: <434815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434815#issuecomment-4179055101
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The fix probably needs to figure out which output path to use from the JSON rather than hardcoding `"out"`. Maybe take the first key from the `outputs` map, or add a dedicated attribute for it.

I could imagine some possible attribute changes, but I prefer to leave it to someone who actually has a use case.
Here are some candidate designs:
- `paths` and/or `pathsToMerge` as attribute sets, whose attribute names are the output names to write to.
- `envOutputName` for non-attribute-set scenarios.
