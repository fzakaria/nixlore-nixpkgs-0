From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-oneapi-toolkit: fix C++ standard library headers in stdenv
Date: Mon, 28 Sep 2026 01:16:44 +0000
Message-ID: <567067.c5861626103@nixpkgs.nixlore.dev>
In-Reply-To: <567067@nixpkgs.nixlore.dev>
References: <567067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567067#issuecomment-5861626103
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kilyanni thanks. I tried the per-component `autoPatchelf` you mentioned and it works: vtune keeps its bundled `libstdc++`, and other components stop picking it up.

The idea is `dontAutoPatchelf = true`, patch everything except `$out/vtune`, then patch vtune with `addAutoPatchelfSearchPath` on the rest. Two-pass `autoPatchelf` already exists (openjdk, androidenv), but I have not seen it used to isolate bundled libs inside one `$out`, so I want to be careful.

I will open a follow-up PR in the next few days. This one stays the `langCC` header fix only.
