From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.makeOverridable: preserve constructor override and metadata attributes
Date: Tue, 13 Oct 2026 22:38:01 +0000
Message-ID: <461032.rc4264799429@nixpkgs.nixlore.dev>
In-Reply-To: <461032.patch.21021adbe937@nixpkgs.nixlore.dev>
References: <461032@nixpkgs.nixlore.dev> <461032.patch.21021adbe937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461032#discussion_r4264799429
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
> @@ -202,6 +202,85 @@ runTests {
> [...]
> +        };
> +        construct-overridden-result-overrider = {
> +          result-overriders-exist = mapAttrs (_: f: (f { }) ? override) {
> +            inherit construct1 construct1p;
> +          };
> +          result-overrider-functionality = {
> +            overridden = {
> +              inherit ((construct1p { }).override { b = 13; }) a b;

Hey @ShamrockLee, I know this is a while after the fact, but I'm trying to understand the rationale behind the behavior being tested here. It's not the case that `construct0p { }` has an `override` attribute, because the `{ b }: { ... }` function isn't overridable. Why should `construct1p { }` have one? If the author of `construct*` wants `construct1p { }` to return something that itself has an `override` attribute, why shouldn't they do so by wrapping the `{ b }: { ... }` function in `makeOverridable` themself?
