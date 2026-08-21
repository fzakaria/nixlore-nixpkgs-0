From: "prescientmoon" <prescientmoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Fri, 21 Aug 2026 13:49:26 +0000
Message-ID: <547171.rc3830730010@nixpkgs.nixlore.dev>
In-Reply-To: <547171.rc3821094641@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev> <547171.rc3821094641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#discussion_r3830730010
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/secrets.nix b/nixos/modules/security/secrets.nix
> @@ -0,0 +1,349 @@
> [...]
> +  # place. In the future, it might be worth creating a modified version of
> +  # `attrsOf` that does not have this issue, although the added complexity is
> +  # not worth it right now.
> +  safeName =
> +    of:
> +    addCheck str (
> +      s:
> +      if lib.strings.match "[a-zA-Z0-9:_\\.-]*" s == null then

I have since made it so empty filenames are not accepted. As for the other ones, what would a good solution look like? Should we enforce the presence of at least one non-dot character? (that would fix the `.` and `..` issue) 

Moreover, isn't `-rf` a perfectly valid filename? Me and lassulus skimmed over the bash-based `plain` backend during today's meeting, and couldn't find any spots where this would cause vulnerabilities, although it's possible we missed something.

Still, I'm considering rewriting the `plain` backend to Python anyways, as doing things in Bash sucks. Indeed, the `plain` backend's local deployment script is non spec compliant, as it deploys stale files as well (since parsing the input generator/file pair list using `read` is very painful).
