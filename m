From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lib.types.addCheck is broken on types implementing substSubModules
Date: Wed, 18 Mar 2026 09:45:32 +0000
Message-ID: <498911.c4081130911@nixpkgs.nixlore.dev>
In-Reply-To: <498911@nixpkgs.nixlore.dev>
References: <498911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498911#issuecomment-4081130911
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is a distinct issue from https://github.com/NixOS/nixpkgs/issues/396021, and probably easier to solve. Recursively reintroducing the check in the output of substSubModules should do the trick?

Yes probably. But also note that we have merge.v2 now. It uses `check` as part of merging. Reintroducing `check` needs to happen in a way that merge.v2 would pick that up.

Alternatively we could also think about how to avoid the `getSubModules` `substSubModules` altogether

So we don't reconstruct types. This would probably also save a lot of performance, since we reconstruct every submodule, which is potentially a lot.
