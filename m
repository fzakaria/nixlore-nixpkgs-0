From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rubyPackages: Add version regression checks + fix regressions
Date: Fri, 14 Nov 2025 21:38:25 +0000
Message-ID: <461637.rc2529023495@nixpkgs.nixlore.dev>
In-Reply-To: <461637.patch.510cc6fe95d9@nixpkgs.nixlore.dev>
References: <461637@nixpkgs.nixlore.dev> <461637.patch.510cc6fe95d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461637#discussion_r2529023495
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/update-ruby-packages.checks.nix b/maintainers/scripts/update-ruby-packages.checks.nix
> @@ -0,0 +1,204 @@
> [...]
> +    in
> +    compact results;
> +
> +  checkRegression =
> +    entry: message:
> +    if
> +      # Gems being added or gems being removed won't cause failures.
> +      !(isNull entry.new || isNull entry.old)

Nit: I feel like

```suggestion
            !isNull entry.new && !isNull entry.old
```

would be more readable, by avoiding the grouping and using a single operator in the expression.
