From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchgit: take `postCheckout` to allow gathering revision and commit metadata without leaving `.git`
Date: Fri, 28 Nov 2025 14:47:20 +0000
Message-ID: <465497.rc2571894259@nixpkgs.nixlore.dev>
In-Reply-To: <465497.patch.89746696de5f@nixpkgs.nixlore.dev>
References: <465497@nixpkgs.nixlore.dev> <465497.patch.89746696de5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465497#discussion_r2571894259
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/tests.nix b/pkgs/build-support/fetchgit/tests.nix
> @@ -113,6 +127,18 @@
> [...]
> +    fetchTags = true;
> +    leaveDotGit = false;
> +    hash = "sha256-y7l+46lVP2pzJwGON5qEV0EoxWofRoWAym5q9VXvpc8=";
> +    postCheckout = ''
> +      { git -C "$out" describe --tags --always 2>&1 || echo "git describe failed"; } | tee "$out/describe-output.txt"
> +    '';
> +  };
> +

Ah, now I see where the concerns about `git describe` are coming from. I definitely think it's possible to check if the `.git` repository is still present and useful with a less fragile command.

Perhaps adding `rec` to the function args and changing `postCheckout` to something like the below?
```
expected_rev=${lib.escapeShellArg rev}
git -C "$out" rev-parse HEAD | tee "$out"/head.txt
head_rev="$(<"$out"/head.txt)"
if [[ "$head_rev" != "$expected_rev" ]]; then
    echo 'unexpected revision at HEAD' >&2
    echo "expected $expected_rev" >&2
    echo "found $head_rev" >&2
    exit 1
fi
```
