From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab-ci-linter: init at 2.4.0
Date: Wed, 24 Sep 2025 13:11:51 +0000
Message-ID: <445230.rc2375751396@nixpkgs.nixlore.dev>
In-Reply-To: <445230.patch.664b29a0eea1@nixpkgs.nixlore.dev>
References: <445230@nixpkgs.nixlore.dev> <445230.patch.664b29a0eea1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445230#discussion_r2375751396
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitlab-ci-linter/package.nix b/pkgs/by-name/gi/gitlab-ci-linter/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    "-s"
> +    "-w"
> +    "-X main.version=${finalAttrs.version}"
> +  ];
> +  env.CGO_ENABLED = 0;
> +
> +  meta = {
> +    description = "gitlab-ci lint tool for validating .gitlab-ci.yml using Gitlab API. Can be used as git pre-commit hook. Can be used with custom Gitlab instance.";

```suggestion
    description = ".gitlab-ci.yml lint helper tool";
    longDescription = ''
      This tool uses the [Gitlab API](https://docs.gitlab.com/ce/api/lint.html) to validate your local .gitlab-ci.yml.
      It can be installed as a git pre-commit hook, preventing commit (and, by extension, push) of an invalid .gitlab-ci.yml.
    '';
```
the repo description was a bit too long for `meta.description`, so here's adaptation of the first readme paragraph (+ corrected some grammatical mistakes)
