From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/temporal: tests: Lower `temporal` command timeout to 1 minute
Date: Wed, 19 Nov 2025 16:51:47 +0000
Message-ID: <462916.rc2542834372@nixpkgs.nixlore.dev>
In-Reply-To: <462916.patch.93f8481521b7@nixpkgs.nixlore.dev>
References: <462916@nixpkgs.nixlore.dev> <462916.patch.93f8481521b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462916#discussion_r2542834372
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/temporal.nix b/nixos/tests/temporal.nix
> @@ -274,32 +274,32 @@
> [...]
>        assert len(workflow_json) == 0
>  
> -      out = temporal.wait_until_succeeds("temporal-hello-workflow.py")
> +      out = temporal.wait_until_succeeds("temporal-hello-workflow.py", timeout=60)
>        assert "Result: Hello, World!" in out
>  
> -      workflow_json = json.loads(temporal.wait_until_succeeds("temporal workflow list --output json"))
> +      workflow_json = json.loads(temporal.wait_until_succeeds("temporal workflow list --output json", timeout=60))

The test hangs for me in this place:
```
vm-test-run-temporal> temporal: (finished: waiting for success: temporal-hello-workflow.py, in 3.33 seconds)
vm-test-run-temporal> temporal: waiting for success: temporal workflow list --output json
vm-test-run-temporal> temporal # time=2025-11-19T16:48:36.511 level=ERROR msg="failed reaching server: context deadline exceeded"
vm-test-run-temporal> temporal # time=2025-11-19T16:48:42.617 level=ERROR msg="failed reaching server: context deadline exceeded"
vm-test-run-temporal> temporal # time=2025-11-19T16:48:53.703 level=ERROR msg="failed reaching server: context deadline exceeded"
vm-test-run-temporal> temporal # time=2025-11-19T16:48:59.797 level=ERROR msg="failed reaching server: context deadline exceeded"
vm-test-run-temporal> temporal # time=2025-11-19T16:49:05.886 level=ERROR msg="failed reaching server: context deadline exceeded"
vm-test-run-temporal> temporal # time=2025-11-19T16:49:11.971 level=ERROR msg="failed reaching server: context deadline exceeded"
vm-test-run-temporal> temporal # time=2025-11-19T16:49:18.070 level=ERROR msg="failed reaching server: context deadline exceeded"
vm-test-run-temporal> temporal # time=2025-11-19T16:49:24.167 level=ERROR msg="failed reaching server: context deadline exceeded"
vm-test-run-temporal> temporal # time=2025-11-19T16:49:35.267 level=ERROR msg="failed reaching server: context deadline exceeded"
vm-test-run-temporal> temporal # time=2025-11-19T16:49:41.357 level=ERROR msg="failed reaching server: context deadline exceeded"
vm-test-run-temporal> temporal # time=2025-11-19T16:49:47.453 level=ERROR msg="failed reaching server: context deadline exceeded"
vm-test-run-temporal> temporal # time=2025-11-19T16:49:53.539 level=ERROR msg="failed reaching server: context deadline exceeded"
vm-test-run-temporal> temporal # time=2025-11-19T16:49:59.629 level=ERROR msg="failed reaching server: context deadline exceeded"
vm-test-run-temporal> temporal # time=2025-11-19T16:50:05.719 level=ERROR msg="failed reaching server: context deadline exceeded"
vm-test-run-temporal> temporal # time=2025-11-19T16:50:11.804 level=ERROR msg="failed reaching server: context deadline exceeded"
vm-test-run-temporal> temporal # time=2025-11-19T16:50:17.892 level=ERROR msg="failed reaching server: context deadline exceeded"
vm-test-run-temporal> temporal # time=2025-11-19T16:50:23.984 level=ERROR msg="failed reaching server: context deadline exceeded"
vm-test-run-temporal> temporal # time=2025-11-19T16:50:30.083 level=ERROR msg="failed reaching server: context deadline exceeded"
vm-test-run-temporal> temporal # time=2025-11-19T16:50:36.170 level=ERROR msg="failed reaching server: context deadline exceeded"
vm-test-run-temporal> temporal # time=2025-11-19T16:50:42.258 level=ERROR msg="failed reaching server: context deadline exceeded"
vm-test-run-temporal> temporal # time=2025-11-19T16:50:48.345 level=ERROR msg="failed reaching server: context deadline exceeded"
vm-test-run-temporal> temporal # time=2025-11-19T16:50:54.429 level=ERROR msg="failed reaching server: context deadline exceeded"
vm-test-run-temporal> temporal # time=2025-11-19T16:51:00.518 level=ERROR msg="failed reaching server: context deadline exceeded"
vm-test-run-temporal> temporal # time=2025-11-19T16:51:06.605 level=ERROR msg="failed reaching server: context deadline exceeded"
vm-test-run-temporal> temporal # time=2025-11-19T16:51:17.689 level=ERROR msg="failed reaching server: context deadline exceeded"
vm-test-run-temporal> temporal # time=2025-11-19T16:51:23.775 level=ERROR msg="failed reaching server: context deadline exceeded"
error: interrupted by the user
```
