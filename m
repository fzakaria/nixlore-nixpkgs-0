From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab-ci-linter: init at 2.4.0
Date: Mon, 22 Sep 2025 14:36:36 +0000
Message-ID: <445230.rc2368748681@nixpkgs.nixlore.dev>
In-Reply-To: <445230.patch.664b29a0eea1@nixpkgs.nixlore.dev>
References: <445230@nixpkgs.nixlore.dev> <445230.patch.664b29a0eea1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445230#discussion_r2368748681
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitlab-ci-linter/package.nix b/pkgs/by-name/gi/gitlab-ci-linter/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  CGO_ENABLED = 0;
> +
> +  meta = {
> +    description = "gitlab-ci lint tool for validating .gitlab-ci.yml using Gitlab API. Can be used as git pre-commit hook. Can be used with custom Gitlab instance.";
> +    homepage = "https://gitlab.com/orobardet/gitlab-ci-linter";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ caniko ];
> +    mainProgram = pname;

reusing pname is an antipattern tho, spell the executables and paths explicitly
```suggestion
    mainProgram = "gitlab-ci-linter";
```
