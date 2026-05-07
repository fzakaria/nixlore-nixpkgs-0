From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fakecloud: init at 0.13.3, buildGithubBinary: init
Date: Thu, 07 May 2026 16:17:25 +0000
Message-ID: <517036.rc3202979010@nixpkgs.nixlore.dev>
In-Reply-To: <517036.patch.2c54662decf9@nixpkgs.nixlore.dev>
References: <517036@nixpkgs.nixlore.dev> <517036.patch.2c54662decf9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517036#discussion_r3202979010
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/github-binary/update.nix b/pkgs/build-support/github-binary/update.nix
> @@ -0,0 +1,71 @@
> [...]
> +  if [[ "$old_version" = "$latest_version" ]]; then
> +      echo "${pname} is already at the latest version $latest_version."
> +      exit 0
> +  fi
> +
> +  platform_assets=()
> +
> +  for platform in ${lib.concatStringsSep " " platforms}; do

```suggestion
  for platform in ${lib.escapeShellArgs platforms}; do
```
