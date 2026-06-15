From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authentik: add updateScript
Date: Mon, 15 Jun 2026 13:42:02 +0000
Message-ID: <492436.rc3413909905@nixpkgs.nixlore.dev>
In-Reply-To: <492436.rc3406817863@nixpkgs.nixlore.dev>
References: <492436@nixpkgs.nixlore.dev> <492436.rc3406817863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492436#discussion_r3413909905
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/authentik/update.sh b/pkgs/by-name/au/authentik/update.sh
> @@ -0,0 +1,190 @@
> [...]
> +fi
> +clientgoTag="v$clientgoVersion"
> +
> +prevAuthentikVersion=
> +prevClientgoVersion=
> +if [[ -f "$json" ]]; then
> +  prevAuthentikVersion="$(jq -r .authentik.version "$json" || :)"
> +  prevClientgoVersion="$(jq -r .clientgo.version "$json" || :)"

The intention here is, that the script should continue to run and produce a valid json file in any case, even if the original file is missing or corrupt.

The ` // ""` is not necessary, because in case of a field access error, jq just returns `null` which is totally fine for the rest of the script, as ii's only used in the `if [[ "$prevAuthentikVersion" == "$authentikVersion" ]]; then` check. jq only errors out on invalid input (or when run with `-e`), which I just treat as a non existing file.

I'm so used to `:` being bash feature, that I never thought about `|| true`. But it seems the later is the preferred one in nixpkgs, so I will change it.

Using the `|| :` (or `|| true`)  syntax for error handling is intended in the script. I run all my scripts with `-e`, even if that means ignoring errors is more common than failing directly. It just reduces the risk of missing an error case when changing something later.

As said earlier, the script should always produce a valid json file. Even if some hash fails to compute, the json file should contain a valid hash. Some parts in nixpkgs allow the empty hash as a valid input and assume the zero hash instead. But the plain `mkDerivation` function does not accept an empty `outputHash` and aborts. So I just set the fake hash for all unknown hashes, to ensure the script will always run after a failed update attempt.
