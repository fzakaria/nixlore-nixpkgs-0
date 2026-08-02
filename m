From: "ManUtopiK" <ManUtopiK@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bifrost: init at 2.1.3
Date: Sun, 02 Aug 2026 09:29:22 +0000
Message-ID: <548274.c5156860548@nixpkgs.nixlore.dev>
In-Reply-To: <548274@nixpkgs.nixlore.dev>
References: <548274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548274#issuecomment-5156860548
X-GitHub-Login: ManUtopiK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @mio-19, thanks for flagging this rather than just landing it.

You're right that we can't both use `pkgs/by-name/bi/bifrost`: the attribute name is globally unique, so it's a real conflict and not just a merge conflict.

For context, the two projects are unrelated:

- #521236 (opened May 17): [maximhq/bifrost](https://github.com/maximhq/bifrost), an OpenAI-compatible LLM gateway (Go daemon + a `services.bifrost` NixOS module). Main program is `bifrost-http`.
- #548274 (this PR): [zacharee/Bifrost](https://github.com/zacharee/Bifrost), a Samsung firmware downloader (Compose desktop app). Main program is `Bifrost`.

There's no written rule in `pkgs/README.md` for homonyms, but the usual outcome is that one package keeps the bare name and the other gets a qualified one. My suggestion would be to keep `bifrost` for #521236 because it's been open since May and is only waiting on a reviewer, and the upstream binary is literally named `bifrost`, and to rename this one to something like `bifrost-samsung`, keeping `pname = "bifrost"` so users still see the upstream name. Incidentally, your patches show `rootProject.name = "SamloaderKotlin"`, so `samloader-kotlin` might be an option too if upstream is a rename of that project.

That said, I don't want to claim the name unilaterally. If you'd rather have both disambiguated (`bifrost-gateway` and `bifrost-samsung`, leaving `bifrost` unused), I'm fine with that as well, it just means I'd also rename the NixOS module. Happy to go with whatever a committer prefers.
