From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/terraform-backend: init module
Date: Sat, 19 Sep 2026 16:38:41 +0000
Message-ID: <554986.rc4053836039@nixpkgs.nixlore.dev>
In-Reply-To: <554986.patch.060f62784ffd@nixpkgs.nixlore.dev>
References: <554986@nixpkgs.nixlore.dev> <554986.patch.060f62784ffd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554986#discussion_r4053836039
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/terraform-backend.nix b/nixos/tests/terraform-backend.nix
> @@ -0,0 +1,111 @@
> [...]
> +        machine.succeed("mkdir -p /tmp/tf && cp ${mainTf} /tmp/tf/main.tf")
> +        machine.succeed("cd /tmp/tf && env ${ownerEnv} tofu init -no-color")
> +        machine.succeed("cd /tmp/tf && env ${ownerEnv} tofu apply -auto-approve -no-color")
> +        secret = machine.succeed("cd /tmp/tf && env ${ownerEnv} tofu output -raw value").strip()
> +        machine.succeed("ls -A /var/lib/terraform-backend/states | grep .")
> +
> +    with subtest("state is encrypted at rest"):
> +        # Positive control first: without it, a quoting bug or a missing directory would

Doing a positive control is a great idea, but you haven't asserted the shape of the secret, so we might be grepping for the empty string. A length check and a regex check could do the trick.

You also haven't asserted that an unencrypted state would contain the secret verbatim. If it's JSON and the password allows `"` or (unlikely) some other character that would be escaped, you might miss it.
