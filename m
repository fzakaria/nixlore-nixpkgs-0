From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_ejabberd:_26.02_=E2=86=92_26.04?=
Date: Wed, 08 Apr 2026 08:18:24 +0000
Message-ID: <504293.rc3050041693@nixpkgs.nixlore.dev>
In-Reply-To: <504293.rc3040845398@nixpkgs.nixlore.dev>
References: <504293@nixpkgs.nixlore.dev> <504293.rc3040845398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504293#discussion_r3050041693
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

It’s better to wrap the variable in a string in scripts. If touching the line, I don’t see why not increase compatibility in favor of Bash—what is Bash even getting you over POSIX `[`? This is less things for users to know to modify since `[` works everywhere scripting does.
