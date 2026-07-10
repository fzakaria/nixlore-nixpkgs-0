From: "Samuel-Martineau" <Samuel-Martineau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Janet: Prototype setup hooks and bundles
Date: Fri, 10 Jul 2026 05:12:58 +0000
Message-ID: <540208.rc3556513148@nixpkgs.nixlore.dev>
In-Reply-To: <540208.rc3556506481@nixpkgs.nixlore.dev>
References: <540208@nixpkgs.nixlore.dev> <540208.rc3556506481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540208#discussion_r3556513148
X-GitHub-Login: Samuel-Martineau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/janet/hooks/bundle-shim-jpm-hook.sh b/pkgs/development/interpreters/janet/hooks/bundle-shim-jpm-hook.sh
> @@ -0,0 +1,20 @@
> [...]
> +    mkdir bundle
> +
> +    cat << EOF > bundle/info.jdn
> +{:name "$pname"}
> +EOF
> +
> +    cat << EOF > bundle/init.janet
> +(use @@spork@/lib/janet/spork/declare-cc)

Janet requires absolute paths to be prefixed by `@`.
