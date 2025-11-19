From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/temporal: tests: Lower `temporal` command timeout to 1 minute
Date: Wed, 19 Nov 2025 18:09:36 +0000
Message-ID: <462916.rc2543069646@nixpkgs.nixlore.dev>
In-Reply-To: <462916.rc2542834372@nixpkgs.nixlore.dev>
References: <462916@nixpkgs.nixlore.dev> <462916.rc2542834372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462916#discussion_r2543069646
X-GitHub-Login: jpds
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

This is what I sent to upstream in the linked GitHub issue in the description - if you rerun the test again - it'll eventually work.

Hence the reduction in the timeout for when it doesn't. 

Edit: my plan for tomorrow hopefully is to integrate Cassandra to see if it's just an issue with SQLite.
