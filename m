From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] docs: gitlab-runner with example & VM test (shell-runner & podman-runner)
Date: Thu, 27 Nov 2025 11:43:29 +0000
Message-ID: <441161.rc2568257115@nixpkgs.nixlore.dev>
In-Reply-To: <441161.patch.9369697ded5c@nixpkgs.nixlore.dev>
References: <441161@nixpkgs.nixlore.dev> <441161.patch.9369697ded5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441161#discussion_r2568257115
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/gitlab/runner_test.py b/nixos/tests/gitlab/runner_test.py
> @@ -0,0 +1,146 @@
> [...]
> +        -d @{nix.create_runner_payload_file} \
> +        http://gitlab/api/v4/user/runners
> +    """
> +    )[1]
> +    obj = json.loads(resp)
> +    r.id = obj["id"]
> +    r.token = obj["token"]
> +    print("==> Registered runner '{r.id}' with token '{r.token}'.")

String formatting is incorrect. The f-string prefix is missing from this print statement, so `{r.id}` and `{r.token}` will be printed literally instead of their values.
```suggestion
    print(f"==> Registered runner '{r.id}' with token '{r.token}'.")
```
