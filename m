From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: 18.8.0 -> 18.9.0
Date: Thu, 19 Mar 2026 09:48:41 +0000
Message-ID: <501023.rc2958922343@nixpkgs.nixlore.dev>
In-Reply-To: <501023.rc2955127853@nixpkgs.nixlore.dev>
References: <501023@nixpkgs.nixlore.dev> <501023.rc2955127853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501023#discussion_r2958922343
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitlab-runner/fixup-script-legacy-tests.patch b/pkgs/by-name/gi/gitlab-runner/fixup-script-legacy-tests.patch
> @@ -0,0 +1,15 @@
> [...]
> +@@ -59,7 +59,9 @@ func (e *Executor) Execute(ctx context.Context, script string) error {
> + 	cmd.Stdout = e.config.Stdout
> + 	cmd.Stderr = e.config.Stderr
> + 	cmd.Env = e.config.Env
> +-	cmd.Dir = e.config.WorkDir
> ++	// On NixOS, that would be `/homeless-shelter` during the build.
> ++	// Run the tests on the tmp directory instead.
> ++	cmd.Dir = os.TempDir()

That worked, thanks!
