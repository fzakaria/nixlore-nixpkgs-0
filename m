From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchgit: take `postCheckout` to allow gathering revision and commit metadata without leaving `.git`
Date: Tue, 16 Dec 2025 14:14:18 +0000
Message-ID: <465497.rc2623450479@nixpkgs.nixlore.dev>
In-Reply-To: <465497.patch.89746696de5f@nixpkgs.nixlore.dev>
References: <465497@nixpkgs.nixlore.dev> <465497.patch.89746696de5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465497#discussion_r2623450479
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/tests.nix b/pkgs/build-support/fetchgit/tests.nix
> @@ -17,6 +17,33 @@
> [...]
> +    name = "describe-tag-nix-source";
> +    url = "https://github.com/NixOS/nix";
> +    tag = "2.3.15";
> +    hash = "sha256-7DszvbCNTjpzGRmpIVAWXk20P0/XTrWZ79KSOGLrUWY=";
> +    postCheckout = ''
> +      { git -C "$out" describe || echo "git describe failed"; } | tee describe-output.txt
> +    '';
> +  };

I _think_ the goal of this test is to verify that the lines in `nix-prefetch-git` calling `git update-ref` work as expected. However, if the output from the `git describe` command changes, or the command fails entirely, that'll only be visible if someone manually reviews the build logs and spots the change, which means this test isn't adding anything that isn't provided by `collect-rev` and `simple-tag`.

I'd advocate for one of the below:

*   Include `describe-output.txt` in the output directory, so a change in the output will cause a build failure when the hash doesn't match.

        { git -C "$out" describe || echo "git describe failed"; } | tee "$out"/describe-output.txt

*   Explicitly check the output of the `git describe` command:

         describe_output="$(git -C "$out" describe)"
         if [[ "$describe_output" != '2.3.15' ]]; then
             echo "Unexpected \`git describe' output: $describe_output" >&2
             exit 1
         fi
