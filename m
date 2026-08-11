From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hunk: move skills to `$out/share/skills/hunk`
Date: Tue, 11 Aug 2026 17:34:29 +0000
Message-ID: <551371.rc3760281919@nixpkgs.nixlore.dev>
In-Reply-To: <551371.patch.89a98a8f7a81@nixpkgs.nixlore.dev>
References: <551371@nixpkgs.nixlore.dev> <551371.patch.89a98a8f7a81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551371#discussion_r3760281919
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hu/hunk/package.nix b/pkgs/by-name/hu/hunk/package.nix
> @@ -71,6 +71,16 @@ stdenv.mkDerivation {
> [...]
> +  # Teach `hunk skill path` to find the FHS layout under share/skills/$pname
> +  # (https://github.com/NixOS/nixpkgs/issues/547426) instead of $out/skills.
> +  postPatch = ''
> +    substituteInPlace src/core/paths.ts \
> +      --replace-fail \
> +        'join("node_modules", "hunkdiff", HUNK_REVIEW_SKILL_RELATIVE_PATH),' \
> +        'join("node_modules", "hunkdiff", HUNK_REVIEW_SKILL_RELATIVE_PATH),
> +    join("share", "skills", "${pname}", "hunk-review", "SKILL.md"),'

```suggestion
    join("share", "skills", "hunk", "hunk-review", "SKILL.md"),'
```
