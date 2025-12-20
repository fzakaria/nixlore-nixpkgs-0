From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] stdenv/darwin: remove workarounds and do cleanup
Date: Sat, 20 Dec 2025 18:17:25 +0000
Message-ID: <463900.rc2637258319@nixpkgs.nixlore.dev>
In-Reply-To: <463900.patch.ad2b074402ac@nixpkgs.nixlore.dev>
References: <463900@nixpkgs.nixlore.dev> <463900.patch.ad2b074402ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463900#discussion_r2637258319
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -549,7 +499,7 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
>              }
>            ))
>            // {
> -            inherit (super.llvmPackages) override;
> +            inherit (super."llvmPackages_${llvmVersion}") override;
>            };

I believe this produces incorrect results, as the `.override` will drop the `.overrideScope` changes. It was like this before for bug‐compatibility, but making sure `.override` and `.overrideScope` both work correctly seems like an important part of the clean‐up here – unless it’s intentional that these `.overrideScope`s get dropped completely when a user does `llvmPackages.override`? For early bootstrap stages I could see that potentially making sense, but is it what we want for the final `.overrideScope`?

Assuming we do want these `.overrideScope`s to be applied post‐`.override`, per https://github.com/NixOS/nixpkgs/pull/445668#discussion_r2455560268, I believe that what we’ll want to do here is define a function like `overrideLlvmPackagesScope = llvmPackages: f: lib.makeOverridable (lib.mirrorFunctionArgs llvmPackages.override (args: (llvmPackages.override args).overrideScope f));`. Then we can skip the `//` stuff here, and just use htat instead of `.overrideScope`. If this results in a measurable eval perf impact, then I think `overrideLlvmPackagesScope = llvmPackages: f: llvmPackages.overrideScope f // { override = g: overrideLlvmPackagesScope (llvmPackages.override g) f; };` would avoid that at the expense of being less pleasant, but it probably isn’t necessary.

Of course having to do this kind of stuff is not very pleasant in general, but the various override interfaces interacting badly with each other is a known problem; we have special cases for `.overrideAttrs` but not `.overrideScope`. See https://github.com/NixOS/nixpkgs/issues/447012 and https://github.com/NixOS/nixpkgs/pull/454997 for the general case here; I’d like to work on unifying these interfaces rather than adding on more elaborate/generalized special cases every time it comes up, but I haven’t had the time lately…
