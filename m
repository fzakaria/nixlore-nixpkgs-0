From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-authentication-service: init
Date: Thu, 25 Jun 2026 14:47:21 +0000
Message-ID: <527621.rc3475312874@nixpkgs.nixlore.dev>
In-Reply-To: <527621.rc3473829250@nixpkgs.nixlore.dev>
References: <527621@nixpkgs.nixlore.dev> <527621.rc3473829250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527621#discussion_r3475312874
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/matrix/matrix-authentication-service-upstream.nix b/nixos/tests/matrix/matrix-authentication-service-upstream.nix
> @@ -0,0 +1,445 @@
> [...]
> +
> +        # To login with Upstream (Dex) the page returns a clickable link; we hardcode
> +        # it here since we already know its shape.
> +        upstream_url = f"https://${masDomain}:8080/upstream/authorize/${masULID}?id={client_id}&kind=continue_authorization_grant"
> +        mock_login_url = follow(follow(upstream_url))
> +
> +        mock_body = fetch(mock_login_url)
> +        _match = re.search(r'state=([^"&]+)">', mock_body)

So nothing to do we can resolve ?
