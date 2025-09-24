From: "adrian-gierakowski" <adrian-gierakowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] process-compose: use finalAttrs pattern instead of rec
Date: Wed, 24 Sep 2025 09:51:30 +0000
Message-ID: <445747.c3327512948@nixpkgs.nixlore.dev>
In-Reply-To: <445747@nixpkgs.nixlore.dev>
References: <445747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445747#issuecomment-3327512948
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> by the way, why use finalAttrs instead of rec? is there any difference?

cause when you use `overrideAattrs` to override `src` and `version` it will actually override in all the places where you use `finalAttrs.version`, but with `rec` it's sealed so for example `version` used in `ldflags` will remain unchanged, even though derivation's version is overridden
