From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wrapGAppsHook: only wrap out/$outputBin by default
Date: Tue, 02 Jun 2026 10:33:16 +0000
Message-ID: <526688.c4601518021@nixpkgs.nixlore.dev>
In-Reply-To: <526688@nixpkgs.nixlore.dev>
References: <526688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526688#issuecomment-4601518021
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm working on adding some tests and this didn't quite work yet as-is: 

* ~It seems like `$outputBin` is not yet populated when the hook is added/run - if I run `_prepareWrapGAppsHookMayRunForOutput` again inside `wrapGAppsHook` it works but that's not very clean. On the other hand, checking the output lists in practice is not an expensive operation, so maybe it's okay.~
* Also, I can't assume structuredAttrs are actually enabled yet, so a quoted expansion of `"${wrapGAppsInOutputs[@]}"` doesn't work. But since we know these should be just match relevant outputs and won't contain whitespace this can be fixed by not quoting.

~Is there a way to ensure that the top-level code in this hook runs after `multiple-outputs.sh`?~
