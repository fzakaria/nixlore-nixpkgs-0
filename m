From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] utils: init genSecretsReplacement
Date: Sun, 17 May 2026 19:23:27 +0000
Message-ID: <503858.rc3255347876@nixpkgs.nixlore.dev>
In-Reply-To: <503858.patch.0e36d72d043f@nixpkgs.nixlore.dev>
References: <503858@nixpkgs.nixlore.dev> <503858.patch.0e36d72d043f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503858#discussion_r3255347876
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/functions/secrets.section.md b/doc/functions/secrets.section.md
> @@ -0,0 +1,237 @@
> [...]
> +### JSON configuration file LoadCredential example {#sec-secrets-configuration-files-json-loadcredential}
> +
> +To avoid any permission issue for reading the files containing the secrets,
> +when using systemd the easiest is to use its `LoadCredential` feature.
> +
> +The `gen*SecretsReplacement` functions can be configured to instead return an attrset
> +containing the bash script in the `script` attr and what to give to `LoadCredential`
> +in the `credentials` attr.

It retuns an _additional_ `credentials` attribute, but it always returns an attrset, right?

It's `genJqSecretsReplacementSnippet` that returns only the script as a string.
