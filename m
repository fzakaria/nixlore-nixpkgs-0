From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/selfoss: add support for configuring nginx, add nixos test
Date: Thu, 03 Sep 2026 13:58:51 +0000
Message-ID: <559239.rc3925306189@nixpkgs.nixlore.dev>
In-Reply-To: <559239.rc3919981071@nixpkgs.nixlore.dev>
References: <559239@nixpkgs.nixlore.dev> <559239.rc3919981071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559239#discussion_r3925306189
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/selfoss.nix b/nixos/tests/selfoss.nix
> @@ -0,0 +1,90 @@
> [...]
> +        return json.loads(
> +            machine.succeed(
> +                f"curl --silent --fail --cookie-jar /tmp/cookies.txt --cookie /tmp/cookies.txt"
> +                f" {curl_args} http://selfoss.local{path}"
> +            )
> +        )
> +
> +    login = api("/login", "--data-urlencode 'username=testuser' --data-urlencode 'password=testpass'")

Could be split into two containers, but maybe it's not that useful. Ensuring that the pages are served correctly and that the application can talk to the database is more important IMO
