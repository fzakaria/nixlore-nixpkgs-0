From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support/trivial-builders: use structuredAttrs instead of passAsFile
Date: Mon, 23 Mar 2026 13:36:31 +0000
Message-ID: <498935.c4110661617@nixpkgs.nixlore.dev>
In-Reply-To: <498935@nixpkgs.nixlore.dev>
References: <498935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498935#issuecomment-4110661617
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm doing rebuilds of my `x86_64-linux` NixOS configurations with `structuredAttrsByDefault` enabled and basically trying to fix anything that breaks - and fixing up things adjacent to them.
In this case, I'm not sure `writeCBin` is exercised, but I have supporting evidence this change should work e.g. https://github.com/NixOS/nixpkgs/pull/498931#discussion_r2971447561 . And I know it can't work as-is because `passAsFile` just does not work with `__structuredAttrs`.
