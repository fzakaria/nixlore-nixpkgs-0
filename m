From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Janet: Prototype setup hooks and bundles
Date: Fri, 10 Jul 2026 05:11:03 +0000
Message-ID: <540208.rc3556506481@nixpkgs.nixlore.dev>
In-Reply-To: <540208.patch.396e717498a5@nixpkgs.nixlore.dev>
References: <540208@nixpkgs.nixlore.dev> <540208.patch.396e717498a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540208#discussion_r3556506481
X-GitHub-Login: copilot-pull-request-reviewer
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

The placeholder here is `@@spork@...`, but `makeSetupHook` substitutions are keyed on `@spork@`. As written, the substitution will likely leave an extra leading `@` (e.g. `@/nix/store/...`), producing an invalid module/path in the generated `bundle/init.janet`.
