From: "shuuri-labs" <shuuri-labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] update netbird server modules
Date: Wed, 22 Apr 2026 13:08:38 +0000
Message-ID: <487367.rc3124157232@nixpkgs.nixlore.dev>
In-Reply-To: <487367.rc2983212040@nixpkgs.nixlore.dev>
References: <487367@nixpkgs.nixlore.dev> <487367.rc2983212040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487367#discussion_r3124157232
X-GitHub-Login: shuuri-labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/netbird/client.nix b/nixos/tests/netbird/client.nix
> @@ -78,14 +105,35 @@
> [...]
>      for name in instances:
>        node.wait_for_unit(f"{name}.service")
>        node.wait_for_file(f"/var/run/{name}/sock")
>  
>      for name in instances:
>        wait_until_rcode(node, f"{name} status |& grep -C20 Disconnected", 0, retries=5)
> +
> +    # Verify environment variables are set correctly for advanced client

I've removed them along with the extra test clients. The test now checks core functionality (services start and reach 'Disconnected' state)
