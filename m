From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/forgejo: regenerate authorized_principals on startup
Date: Sun, 02 Aug 2026 17:17:56 +0000
Message-ID: <547487.rc3699848047@nixpkgs.nixlore.dev>
In-Reply-To: <547487.r4839268975@nixpkgs.nixlore.dev>
References: <547487@nixpkgs.nixlore.dev> <547487.r4839268975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547487#discussion_r3699848047
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/forgejo.nix b/nixos/tests/forgejo.nix
> @@ -202,6 +241,33 @@ let
>            print(client.succeed("ls -lash /tmp/repo-clone"))
>            assert "hello world" == client.succeed("cat /tmp/repo-clone/testfile").strip()
>  
> +          with subtest("authorized_keys and authorized_principals are regenerated on startup"):
> +              # Principals can only be added via the web UI form (there is no
> +              # REST API for them); add-test-principal drives that form with a
> +              # session cookie jar. Any step failing makes the helper exit
> +              # non-zero, surfacing problems loudly.

```suggestion
              # principals can only be added through the web UI
```
reworded duplicate of the helper's header comment. the last sentence restates `set -euo pipefail`, which definitely doesn't need a comment explaining it, and `server.succeed` already fails the test on non-zero.
