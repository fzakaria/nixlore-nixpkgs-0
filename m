From: "MarkusZoppelt" <MarkusZoppelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hunk: move skills to `$out/share/skills/hunk`
Date: Tue, 11 Aug 2026 07:32:55 +0000
Message-ID: <551371.rc3756046326@nixpkgs.nixlore.dev>
In-Reply-To: <551371.rc3755902976@nixpkgs.nixlore.dev>
References: <551371@nixpkgs.nixlore.dev> <551371.rc3755902976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551371#discussion_r3756046326
X-GitHub-Login: MarkusZoppelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hu/hunk/package.nix b/pkgs/by-name/hu/hunk/package.nix
> @@ -71,6 +71,16 @@ stdenv.mkDerivation {
> [...]
> +  postPatch = ''
> +    substituteInPlace src/core/paths.ts \
> +      --replace-fail \
> +        'join("node_modules", "hunkdiff", HUNK_REVIEW_SKILL_RELATIVE_PATH),' \
> +        'join("node_modules", "hunkdiff", HUNK_REVIEW_SKILL_RELATIVE_PATH),
> +    join("share", "${pname}", HUNK_REVIEW_SKILL_RELATIVE_PATH),'
> +  '';
> +

Could skip the paths.ts patch entirely:

```
install -Dm755 hunk $out/share/$pname/bin/hunk
cp -R skills $out/share/$pname/skills
ln -s ../share/$pname/bin/hunk $out/bin/hunk
```
