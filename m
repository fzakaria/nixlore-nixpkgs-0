From: "maboror" <maboror@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-proxy: init at 0.1.4
Date: Tue, 26 May 2026 08:22:19 +0000
Message-ID: <520318.rc3302299023@nixpkgs.nixlore.dev>
In-Reply-To: <520318.rc3302204849@nixpkgs.nixlore.dev>
References: <520318@nixpkgs.nixlore.dev> <520318.rc3302204849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520318#discussion_r3302299023
X-GitHub-Login: maboror
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wl/wl-proxy/package.nix b/pkgs/by-name/wl/wl-proxy/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +      installShellCompletion --cmd ${b} \
> +        --bash <($out/bin/${b} --generate-completion bash) \
> +        --zsh <($out/bin/${b} --generate-completion zsh) \
> +        --fish <($out/bin/${b} --generate-completion fish)
> +    '') bins
> +  );
> +
> +  doCheck = false;

Good catch — fixed in the PR description (no code change). Corrected the claim to scope-narrowly: only the *scheduling-store layer* is storage-agnostic now. `Core.Hangfire` still ships `Hangfire.PostgreSql` + the pre-existing `HangfireConnectionFactory` (`NpgsqlDataSource` wrapper) because that predates this work and is how the Hangfire backend is wired. Splitting that into a `Core.Hangfire.PostgreSql` package is the natural next step — added to the out-of-scope follow-ups section. Happy to track as a separate ticket if it should land soon.
