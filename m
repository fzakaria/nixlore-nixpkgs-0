From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.makeOverridable: preserve constructor override and metadata attributes
Date: Mon, 19 Oct 2026 00:01:47 +0000
Message-ID: <461032.rc4309340312@nixpkgs.nixlore.dev>
In-Reply-To: <461032.rc4264799429@nixpkgs.nixlore.dev>
References: <461032@nixpkgs.nixlore.dev> <461032.rc4264799429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461032#discussion_r4309340312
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

Ah! I got what you mean.

The idiom is `makeOverridable` before `callPackage`, not after it. The former used to be the only one that works before this PR landed. 

The PR made the latter possible, but didn't mean to change the idiom. I'll rewrite the test and remove the misleading part.
