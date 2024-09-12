From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] Qubes packages (Its alive!)
Date: Thu, 12 Sep 2024 17:09:35 +0000
Message-ID: <341215.c2346825483@nixpkgs.nixlore.dev>
In-Reply-To: <341215@nixpkgs.nixlore.dev>
References: <341215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341215#issuecomment-2346825483
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> how circular dependencies are even supposed to work in the first place.

Well, they don't, derivation circular dependencies needs to be resolved somehow. Some can be merged together, some can be updated to be loosely coupled (E.g use PATH or specific runtime environment variables), but they need to be fixed, derivation can't depend on itself (Except for $out, but it is only known at runtime), because derivation hash = hash of its inputs.

Right now, both of discovered dependency cycles are resolved using absolute system installation paths, and I'm not sure of a proper solution.
