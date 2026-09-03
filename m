From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/selfoss: add support for configuring nginx, add nixos test
Date: Thu, 03 Sep 2026 00:34:51 +0000
Message-ID: <559239.rc3919961074@nixpkgs.nixlore.dev>
In-Reply-To: <559239.patch.2b11bfedc6b4@nixpkgs.nixlore.dev>
References: <559239@nixpkgs.nixlore.dev> <559239.patch.2b11bfedc6b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559239#discussion_r3919961074
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/selfoss.nix b/nixos/tests/selfoss.nix
> @@ -0,0 +1,90 @@
> [...]
> +    registration = api("/source", f"--json '{json.dumps({
> +        "title": "Test feed",
> +        "spout": "spouts_rss_feed",
> +        "url": "http://feed.local/rss.xml",
> +    })}'")
> +    assert registration["success"]
> +
> +    machine.succeed("systemctl start selfoss-update.service")

Would `--wait` work here to avoid the need for retries?
