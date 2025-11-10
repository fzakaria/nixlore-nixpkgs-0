From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/vaultwarden: fix test
Date: Mon, 10 Nov 2025 22:06:08 +0000
Message-ID: <460202.rc2512117580@nixpkgs.nixlore.dev>
In-Reply-To: <460202.patch.36d969b21776@nixpkgs.nixlore.dev>
References: <460202@nixpkgs.nixlore.dev> <460202.patch.36d969b21776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460202#discussion_r2512117580
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/vaultwarden.nix b/nixos/tests/vaultwarden.nix
> @@ -210,9 +210,6 @@ let
>                    output = json.loads(client.succeed(f"bw --nointeraction --raw --session {key} list items"))
>  
>                    assert output[0]['login']['password'] == "${storedPassword}"
> -
> -              with subtest("Check systemd unit hardening"):
> -                  server.log(server.succeed("systemd-analyze security vaultwarden.service | grep -v ✓"))

Shouldn't we rather add more hardening?
