From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeBinaryWrapper: add options to accept empty segments in suffix and prefix
Date: Sun, 11 Oct 2026 16:26:07 +0000
Message-ID: <572812.rc4242310280@nixpkgs.nixlore.dev>
In-Reply-To: <572812.rc4241999828@nixpkgs.nixlore.dev>
References: <572812@nixpkgs.nixlore.dev> <572812.rc4241999828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572812#discussion_r4242310280
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/make-binary-wrapper/empty-segment/empty-segment.c b/pkgs/test/make-binary-wrapper/empty-segment/empty-segment.c
> @@ -0,0 +1,95 @@
> [...]
> +  } else {
> +    assert_success(setenv(env, suffix, 1));
> +  }
> +}
> +
> +int main(int argc, char **argv) {
> +    set_env_prefix("PATH", ":", "/usr/bin:");
> +    #error --prefix PATH would introduce an empty PATH-like segment (empty, or a leading/trailing/doubled `:`). This is interpreted as "search the current directory" by shells, execvp() and the dynamic linker, see https://github.com/NixOS/nixpkgs/security/advisories/GHSA-p7v3-pr2c-8584. Guard the value with e.g. lib.optionalString (list != []), or use --prefix-unchecked if an empty segment is harmless for PATH.

For the advisory: https://github.com/NixOS/nixpkgs/pull/572812/changes/BASE..c273647a52fbd418abaf0410ae5e75c93b2712f6#r4242160628

> Is this a compile-time compiler directive? So this is the model c wrapper to generate?

Yes, the tests in this part are golden tests. See the setup in https://github.com/NixOS/nixpkgs/blob/99c16845b84f5f46508e5a26d3a33a1d7a840604/pkgs/test/make-binary-wrapper/default.nix#L18-L48
