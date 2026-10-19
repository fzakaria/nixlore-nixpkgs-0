From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.makeOverridable: preserve constructor override and metadata attributes
Date: Mon, 19 Oct 2026 01:22:09 +0000
Message-ID: <461032.rc4309613342@nixpkgs.nixlore.dev>
In-Reply-To: <461032.rc4264799429@nixpkgs.nixlore.dev>
References: <461032@nixpkgs.nixlore.dev> <461032.rc4264799429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461032#discussion_r4309613342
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

Oh, thank you for coming back to this! I kept trying to word my reasoning differently and couldn't figure out how. I'm relieved that you see what I was trying to say now.
