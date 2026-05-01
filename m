From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] orioledb: init at 17.20
Date: Fri, 01 May 2026 14:32:26 +0000
Message-ID: <513940.rc3173568162@nixpkgs.nixlore.dev>
In-Reply-To: <513940.patch.97a8d845517b@nixpkgs.nixlore.dev>
References: <513940@nixpkgs.nixlore.dev> <513940.patch.97a8d845517b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513940#discussion_r3173568162
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/orioledb/package.nix b/pkgs/by-name/or/orioledb/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    # is required by the extension build to verify it builds against
> +    # the correctly patched postgresql version.
> +    postPatch = ''
> +      substituteInPlace configure \
> +        --replace-fail "git describe --tags --exact-match" "echo '${src.tag}'"
> +    '';
> +
> +    # TODO: Fix pg_rewind pointing at -dev output, causing a cycle.

Just to prevent a deadlock when this PR is getting ready, is this something you intend to resolve before merge?
