From: "skowalak" <skowalak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-authentication-service: init
Date: Fri, 26 Jun 2026 07:22:26 +0000
Message-ID: <527621.rc3479799523@nixpkgs.nixlore.dev>
In-Reply-To: <527621.rc3473829250@nixpkgs.nixlore.dev>
References: <527621@nixpkgs.nixlore.dev> <527621.rc3473829250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527621#discussion_r3479799523
X-GitHub-Login: skowalak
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

Yes, in my opinion this is resolved.
