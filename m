From: "ljxfstorm" <ljxfstorm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gemini-cli: build bundle, 0.30.0 -> 0.31.0
Date: Wed, 25 Feb 2026 14:41:47 +0000
Message-ID: <493475.c3959723067@nixpkgs.nixlore.dev>
In-Reply-To: <493475@nixpkgs.nixlore.dev>
References: <493475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493475#issuecomment-3959723067
X-GitHub-Login: ljxfstorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we consider introducing this as a variant rather than a full replacement?

Additionally, we could then deprecate `gemini-cli-bin` to streamline maintenance going forward.

Historically, we introduced the `-bin` package because upstream builds were unstable and it offered a much smaller size. Now that upstream has stabilized and the bundle variant addresses the output size issue, maintaining both packages feels redundant.

The only trade-off is the build-time overhead: unless the bundle variant is cached, users will need to perform a full source build, which is much heavier than simply fetching the pre-built `-bin`.
Do we have a way to confirm whether the bundle build will be included in the Hydra cache?
