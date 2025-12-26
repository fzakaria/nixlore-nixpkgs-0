From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.gitlab.runner: correct `aarch` test disabling/enabling
Date: Fri, 26 Dec 2025 14:47:57 +0000
Message-ID: <474345.rc2648333876@nixpkgs.nixlore.dev>
In-Reply-To: <474345.patch.14963ac6abee@nixpkgs.nixlore.dev>
References: <474345@nixpkgs.nixlore.dev> <474345.patch.14963ac6abee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474345#discussion_r2648333876
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/gitlab/runner_test.py b/nixos/tests/gitlab/runner_test.py
> @@ -116,6 +116,9 @@ def test_register_runner(name: str, tokenFile: str):
>  def restart_gitlab_runner_service(runnerConfigs):
>      print("==> Restart Gitlab Runner")
>  
> +    if len(runnerConfigs) == 0:
> +        raise Exception("You must have at least one runner registered!")

There is a typo in the error message: "on" should be "one". The message should read "You must have at least one runner registered!"
