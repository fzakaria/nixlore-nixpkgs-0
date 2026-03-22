From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stirling-pdf: 2.6.0 -> 2.8.0; nixos/stirling-pdf: add integration tests
Date: Sun, 22 Mar 2026 09:34:28 +0000
Message-ID: <499612.rc2971306977@nixpkgs.nixlore.dev>
In-Reply-To: <499612@nixpkgs.nixlore.dev>
References: <499612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499612#discussion_r2971306977
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/stirling-pdf.nix b/nixos/tests/stirling-pdf.nix
> @@ -0,0 +1,106 @@
> [...]
> +    client.start()
> +    client.wait_for_text("Sign in to Server")
> +    client.send_chars("admin", 0.1)
> +    client.send_key("tab", 1)
> +    client.send_chars("stirling\n", 0.1)
> +
> +    # skip telemetry prompt
> +    client.sleep(10)

Unfortunately, not enough sleep duration when running on my system. And @SuperSandro2000 reminded me many times not to rely on `machine.sleep` calls https://github.com/NixOS/nixpkgs/pull/481927#discussion_r2713037064.

I think this is a solution.

```suggestion
    client.wait_for_text("analytics")
```
