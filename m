From: "timhae" <timhae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stirling-pdf: 2.6.0 -> 2.8.0; nixos/stirling-pdf: add integration tests
Date: Mon, 23 Mar 2026 05:44:00 +0000
Message-ID: <499612.rc2972987990@nixpkgs.nixlore.dev>
In-Reply-To: <499612.rc2972313033@nixpkgs.nixlore.dev>
References: <499612@nixpkgs.nixlore.dev> <499612.rc2972313033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499612#discussion_r2972987990
X-GitHub-Login: timhae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/stirling-pdf-desktop.nix b/nixos/tests/stirling-pdf-desktop.nix
> @@ -0,0 +1,121 @@
> [...]
> +    client.wait_for_text("analytics")
> +    client.send_key("shift-tab", 1)
> +    client.send_key("tab", 1)
> +    client.send_key("tab", 1)
> +    client.send_key("kp_enter", 1)
> +
> +    # update password
> +    client.wait_for_text("Password")

Will change that once I am in front of my pc but it looks like the wait never finishes:
```
client: waiting for analytics to appear on screen
```
Which is also what I experience on my pc.. Sometimes the wait_for_text doesn't return for some reason
