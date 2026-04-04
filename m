From: "S0AndS0" <S0AndS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prettier: 3.6.2 -. 3.8.1
Date: Sat, 04 Apr 2026 16:26:17 +0000
Message-ID: <490347.rc3035760088@nixpkgs.nixlore.dev>
In-Reply-To: <490347.patch.99f345cae542@nixpkgs.nixlore.dev>
References: <490347@nixpkgs.nixlore.dev> <490347.patch.99f345cae542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490347#discussion_r3035760088
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prettier/update.sh b/pkgs/by-name/pr/prettier/update.sh
> @@ -45,4 +45,7 @@ update-source-version "${package}" "${latest_version}"
>  echo "Update yarn offline cache hash…"
>  nix-build --attr "${package}.src"
>  yarn-berry-fetcher missing-hashes result/yarn.lock >"${package_dir}/missing-hashes.json"
> +yarn_hash="$(yarn-berry-fetcher prefetch result/yarn.lock "${package_dir}/missing-hashes.json")"
>  rm -f "${package_dir}/package.json"
> +
> +sed --in-place --expression='s/yarnHash = ".*"/yarnHash = "'${yarn_hash}'"/' "${package_dir}/package.nix"

Adding the `-E` (AKA `--regexp-extended` or `-r`) option to `sed` should allow for using capture groups and other fancy features without excessive escapes;

```bash
sed --in-place --regexp-extended --expression="/^\s+yarnHash = .*;$/ {
 	s#(^.*\")(.*)(\";$)#\1${yarn_hash}\3#;
}" "${package_dir}/package.nix"
```
