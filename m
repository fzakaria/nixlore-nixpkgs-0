From: "bodby" <bodby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] factor-lang: 0.101 -> 0.102; Switch to pcre2; mark old versions for removal
Date: Tue, 20 Oct 2026 11:48:07 +0000
Message-ID: <573955.c6290148848@nixpkgs.nixlore.dev>
In-Reply-To: <573955@nixpkgs.nixlore.dev>
References: <573955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573955#issuecomment-6290148848
X-GitHub-Login: bodby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could the builder not just set `FACTOR_ROOTS` to e.g. `src` by default? Does `FACTOR_ROOTS` break if any of the paths listed don't exist (you could, by default, set it to `$src:$src/extra:$src/work`)?

I have a dev shell (no flakes) that sets it to `toString ./.`. I don't want to have to create any config files, and I've had no issues with `buildFactorApplication` other than the fact that it bootstraps the compiler whenever anything changes (I haven't yet tried using multiple vocabs in a single project, not sure if `buildFactorVocab` is needed for everything).
