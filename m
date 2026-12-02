From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/webhook: adopt, use socket activation, add hardening option
Date: Wed, 02 Dec 2026 22:15:21 +0000
Message-ID: <587339.rc4776862155@nixpkgs.nixlore.dev>
In-Reply-To: <587339.rc4760438904@nixpkgs.nixlore.dev>
References: <587339@nixpkgs.nixlore.dev> <587339.rc4760438904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587339#discussion_r4776862155
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/webhook.nix b/nixos/tests/webhook.nix
> @@ -67,5 +105,15 @@ in
> [...]
>          assert response.content == b"Templates are working!"
> +
> +      webhookMachine2.wait_for_open_port(${toString internalPort2})
> +
> +      with subtest("Check that webhooks can be called externally through a reverse proxy via unix sockets"):
> +        response = requests.get("http://localhost:${toString forwardedPort2}/hooks/echo")
> +        print(f"Response code: {response.status_code}")
> +        print("Response: %r" % response.content)

That would be good. Unless it's needed in both successful and failing cases, it should probably go.
