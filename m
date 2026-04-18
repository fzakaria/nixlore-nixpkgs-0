From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_ejabberd:_26.02_=E2=86=92_26.04?=
Date: Sat, 18 Apr 2026 13:20:45 +0000
Message-ID: <504293.rc3105218338@nixpkgs.nixlore.dev>
In-Reply-To: <504293.rc3040845398@nixpkgs.nixlore.dev>
References: <504293@nixpkgs.nixlore.dev> <504293.rc3040845398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504293#discussion_r3105218338
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ej/ejabberd/update.sh b/pkgs/by-name/ej/ejabberd/update.sh
> @@ -8,7 +8,7 @@ version=$(curl -s ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} \
>      https://api.github.com/repos/processone/ejabberd/releases/latest | jq -e -r .tag_name)
>  old_version=$(nix-instantiate --eval -A ejabberd.version | jq -e -r)
>  
> -if [[ $version == "$old_version" ]]; then
> +if [ "$version" = "$old_version" ]; then

I would prefer that, yes. There are a ton of reasons from compatibility to performance. I would convert the shebang to `dash` if it were permitted. There has long been efforts across the broader Linux ecosystem to get the Bashism out, but I’m not going to bother fighting it. From what I have read over the year, it’s also to over quotation escape than under in shell scripts just in case something unexpected leaks in.
