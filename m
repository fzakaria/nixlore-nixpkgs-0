From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.makeOverridable: preserve constructor override and metadata attributes
Date: Wed, 14 Oct 2026 07:19:38 +0000
Message-ID: <461032.rc4267860922@nixpkgs.nixlore.dev>
In-Reply-To: <461032.rc4264799429@nixpkgs.nixlore.dev>
References: <461032@nixpkgs.nixlore.dev> <461032.rc4264799429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461032#discussion_r4267860922
X-GitHub-Login: ShamrockLee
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

`construct0` represents usual build helpers whose definition is called with `callPackage`, `construct1` represents the build helpers which add a custom overrider `.override` to their result derivations.

Examples of `construct1` include fetchers like `fetchurl`, `fetchzip`, `fetchgit`, and `fetchFromGitHub`.

I hope to ultimately elliminate the `construct1` kind of practice and replace their usage with `<pkg>.overrideAttrs`, but it is still quite common, so we need to ensure that they behave correctly.

Update:

Sorry for the massive number of typos in the original version of this comment.
I typed them on my phone, and I was not fully conscious to notice them.
