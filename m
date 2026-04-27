From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-update: fix changelog
Date: Mon, 27 Apr 2026 19:31:05 +0000
Message-ID: <514141.c4329864831@nixpkgs.nixlore.dev>
In-Reply-To: <514141@nixpkgs.nixlore.dev>
References: <514141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514141#issuecomment-4329864831
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Using `src.tag` in `meta` can break if overriding the package (see #367739).

I agree with https://github.com/NixOS/nixpkgs/issues/367739#issuecomment-4276711710. The alternatives to using `finalAttrs.src` are also wrong, they just fail silently. The correct way to do it imo would be to manually override `meta.chaneglog` if you override `src` to not use `tag`. The issue only occurs if you want to evaluate `meta.changelog` after overriding `src`, which isn't that common in the first place.
