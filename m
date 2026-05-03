From: "igor-ramazanov" <igor-ramazanov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] headplane: 0.6.1 -> 0.6.2
Date: Sun, 03 May 2026 03:43:58 +0000
Message-ID: <515299.rc3177581659@nixpkgs.nixlore.dev>
In-Reply-To: <515299.patch.7bbd4f8bfcab@nixpkgs.nixlore.dev>
References: <515299@nixpkgs.nixlore.dev> <515299.patch.7bbd4f8bfcab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515299#discussion_r3177581659
X-GitHub-Login: igor-ramazanov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/headplane.nix b/nixos/tests/headplane.nix
> @@ -0,0 +1,69 @@
> [...]
> +    with subtest("unsupported options are not rendered"):
> +        config = machine.succeed("cat /etc/headplane/config.yaml")
> +        for key in ["info_secret_path:", "subject_claims:", "allow_weak_rsa_keys:", "use_end_session:", "end_session_endpoint:", "post_logout_redirect_uri:"]:
> +            assert key not in config, f"unsupported option {key} still rendered"
> +
> +    with subtest("session cookie is set on login page"):
> +        machine.succeed("curl -sf -c /tmp/cj http://127.0.0.1:3000/admin/login")
> +        machine.succeed("test -s /tmp/cj")

Nice!
