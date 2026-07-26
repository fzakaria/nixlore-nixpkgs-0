From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lix: gate libcpuid/libseccomp to what was linked
Date: Sun, 26 Jul 2026 16:48:28 +0000
Message-ID: <539280.rc3652959714@nixpkgs.nixlore.dev>
In-Reply-To: <539280.rc3624595601@nixpkgs.nixlore.dev>
References: <539280@nixpkgs.nixlore.dev> <539280.rc3624595601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539280#discussion_r3652959714
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
> @@ -226,6 +227,10 @@ lib.makeExtensible (
>            inherit src;
>            hash = "sha256-a5XtutX+NS4wOqxeqbscWZMs99teKick5+cQfbCRGxQ=";
>          };
> +
> +        patches = [
> +          ./gate-pkgconfig-optional-deps-2.95.patch

Thank you for waiting.

I'd rather have this PR pulls (fetchpatch2) from our Gerrit:

- https://gerrit.lix.systems/changes/lix~6114/revisions/1/patch?download&raw for 2.95
- https://gerrit.lix.systems/changes/lix~6113/revisions/1/patch?download&raw for 2.94

This way, we can drop the files in this PR and once this is tested, we can merge.
