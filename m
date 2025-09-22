From: "cmacrae" <cmacrae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] victoriatraces: init at 0.2.0
Date: Mon, 22 Sep 2025 11:52:01 +0000
Message-ID: <441750.rc2367920089@nixpkgs.nixlore.dev>
In-Reply-To: <441750.rc2357875584@nixpkgs.nixlore.dev>
References: <441750@nixpkgs.nixlore.dev> <441750.rc2357875584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441750#discussion_r2367920089
X-GitHub-Login: cmacrae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/victoriatraces/otlp-ingestion.nix b/nixos/tests/victoriatraces/otlp-ingestion.nix
> @@ -0,0 +1,99 @@
> [...]
> +  testScript = ''
> +    machine.wait_for_unit("victoriatraces.service")
> +    machine.wait_for_open_port(10428)
> +    machine.succeed("curl --fail http://localhost:10428/")
> +    machine.succeed("trace-generator")
> +
> +    # Wait for trace to be indexed
> +    machine.sleep(2)

Good catch! I just updated to use `wait_until_succeeds`, re-ran the tests and it looks good
