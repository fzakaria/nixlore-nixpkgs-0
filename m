From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-authentication-service: init
Date: Thu, 25 Jun 2026 10:56:49 +0000
Message-ID: <527621.rc3473835393@nixpkgs.nixlore.dev>
In-Reply-To: <527621@nixpkgs.nixlore.dev>
References: <527621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527621#discussion_r3473835393
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/matrix/matrix-authentication-service-upstream.nix b/nixos/tests/matrix/matrix-authentication-service-upstream.nix
> @@ -0,0 +1,445 @@
> [...]
> +
> +    with subtest("Create Room"):
> +        room_id = json.loads(dex1.succeed(
> +            "curl --fail -s -X POST https://${synapseDomain}:8448/_matrix/client/v3/createRoom "
> +            "-H 'Content-Type: application/json' "
> +            f"-H 'Authorization: Bearer {access_token}' "
> +            "-d '{}'"
> +        ))["room_id"]

This will break with a simple KeyError. I wonder if

```
room_data = json.loads(...)
t.assertContains("room_id",room_data)
room_id=room_data["room_id"]
```

is better here then we'll see the payload if this ever fails.
