From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: document systemd-nspawn test containers
Date: Wed, 14 Jan 2026 08:25:56 +0000
Message-ID: <479968.rc2689451800@nixpkgs.nixlore.dev>
In-Reply-To: <479968.r3659469833@nixpkgs.nixlore.dev>
References: <479968@nixpkgs.nixlore.dev> <479968.r3659469833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479968#discussion_r2689451800
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nspawn-container/run-nspawn/src/run_nspawn/__init__.py b/nixos/modules/virtualisation/nspawn-container/run-nspawn/src/run_nspawn/__init__.py
> @@ -0,0 +1,275 @@
> [...]
> +) -> None:
> +    logging.basicConfig(
> +        format=f"nixos-nspawn({container_name}): %(message)s",
> +        level=logging.WARNING,
> +    )
> +
> +    assert os.geteuid() == 0, (
> +        f"systemd-nspawn requires root to work. You are {os.geteuid()}"

The error message "You are {os.geteuid()}" is unclear. Consider rewording to "You are running as UID {os.geteuid()}" or "Current UID is {os.geteuid()}" for better clarity.
```suggestion
        f"systemd-nspawn requires root to work. Current UID is {os.geteuid()}"
```
