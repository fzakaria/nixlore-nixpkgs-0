From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/selfoss: add support for configuring nginx, add nixos test
Date: Thu, 03 Sep 2026 00:39:28 +0000
Message-ID: <559239.rc3919981071@nixpkgs.nixlore.dev>
In-Reply-To: <559239.patch.2b11bfedc6b4@nixpkgs.nixlore.dev>
References: <559239@nixpkgs.nixlore.dev> <559239.patch.2b11bfedc6b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559239#discussion_r3919981071
X-GitHub-Login: jtojnar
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

Selfoss 2.20 will [no longer require login for local addresses](https://github.com/fossar/selfoss/blob/3088ddc2164ab87cc45fa54bdb5520897359ca99/src/helpers/Authentication/AuthenticationFactory.php#L25). Not sure if we want to do something about it.
