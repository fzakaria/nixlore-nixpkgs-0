From: "priegger" <priegger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.atticd: add test with postgres
Date: Mon, 20 Oct 2025 19:12:43 +0000
Message-ID: <453952.rc2445878225@nixpkgs.nixlore.dev>
In-Reply-To: <453952.patch.aff1cd6c2805@nixpkgs.nixlore.dev>
References: <453952@nixpkgs.nixlore.dev> <453952.patch.aff1cd6c2805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453952#discussion_r2445878225
X-GitHub-Login: priegger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/atticd.nix b/nixos/tests/atticd.nix
> @@ -29,6 +29,40 @@ in
> [...]
> +          {
> +            name = "atticd";
> +            ensureDBOwnership = true;
> +          }
> +        ];
> +      };
> +
> +      systemd.services.atticd.serviceConfig = {

I copy&pasted this from another test. Looks like it was wrong there.

```suggestion
      systemd.services.atticd.unitConfig = {
```
