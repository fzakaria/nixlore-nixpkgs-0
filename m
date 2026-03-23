From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stirling-pdf: 2.6.0 -> 2.8.0; nixos/stirling-pdf: add integration tests
Date: Mon, 23 Mar 2026 06:53:01 +0000
Message-ID: <499612.rc2973202115@nixpkgs.nixlore.dev>
In-Reply-To: <499612.rc2972313033@nixpkgs.nixlore.dev>
References: <499612@nixpkgs.nixlore.dev> <499612.rc2972313033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499612#discussion_r2973202115
X-GitHub-Login: phanirithvij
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

Here's the fix https://github.com/NixOS/nixpkgs/pull/499612/changes#r2973193751

Forcefully lowering the drm resolution is the only fix I could think of. (which would reduce the time taken for the many screenshot + ocr calls)
