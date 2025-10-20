From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] idris2: Move to by-name, clean-up, add `withPackages` helper, make unwrapped compiler
Date: Mon, 20 Oct 2025 20:50:54 +0000
Message-ID: <445120.c3423676087@nixpkgs.nixlore.dev>
In-Reply-To: <445120@nixpkgs.nixlore.dev>
References: <445120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445120#issuecomment-3423676087
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure what default you are talking about in the wrapper. If you are referring to the prelude modules, they will fail to be found without those defaults because the Idris2 compiler has no idea where they are. That's why the mkPrelude helper is needed. Unless you're referring to something else.

The only place I think I mentioned defaults was in response to this comment of yours: https://github.com/NixOS/nixpkgs/pull/445120#discussion_r2440634906

My response was that there's no need to add `--set-default IDRIS2_PREFIX "$out"` because the compiler hard codes that prefix at build time; `IDRIS2_PREFIX` is just a way to override that build time value so there's no benefit in overriding it to the same value it was set to at build time.
