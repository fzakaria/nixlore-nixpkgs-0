From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cortex-tools: init at 0.11.3
Date: Mon, 21 Jul 2025 17:32:44 +0000
Message-ID: <427168.rc2219830514@nixpkgs.nixlore.dev>
In-Reply-To: <427168.patch.822dba5c8721@nixpkgs.nixlore.dev>
References: <427168@nixpkgs.nixlore.dev> <427168.patch.822dba5c8721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427168#discussion_r2219830514
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cortex-tools/package.nix b/pkgs/by-name/co/cortex-tools/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  subPackages = [
> +    "cmd/benchtool"
> +    "cmd/cortextool"
> +    "cmd/e2ealerting"
> +    "cmd/logtool"
> +  ];
> +
> +  meta = {

It looks like there are tests that are run in the repo CI
https://github.com/grafana/cortex-tools/blob/30599226b7becfc58856fd1adf02f838867f7bbf/.github/workflows/validate_pr.yml#L39-L40

Are these tests not relevant to the binaries built in this module? If they are, please add this to the `checkPhase`.

It would also be useful to have the `versionCheckHook`, as it is an option here
https://github.com/grafana/cortex-tools/blob/30599226b7becfc58856fd1adf02f838867f7bbf/cmd/cortextool/main.go#L41
