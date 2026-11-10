From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trios: init at 1.7.0
Date: Tue, 10 Nov 2026 17:21:44 +0000
Message-ID: <581925.rc4528143784@nixpkgs.nixlore.dev>
In-Reply-To: <581925.patch.4d4b4f706354@nixpkgs.nixlore.dev>
References: <581925@nixpkgs.nixlore.dev> <581925.patch.4d4b4f706354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581925#discussion_r4528143784
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trios/package.nix b/pkgs/by-name/tr/trios/package.nix
> @@ -0,0 +1,215 @@
> [...]
> +        ''
> +          yq eval --output-format=json --prettyPrint $src/pubspec.lock > "$out"
> +        '';
> +
> +    updateScript = _experimental-update-script-combinators.sequence [
> +
> +      (nix-update-script {
> +        # Tags carry no `v` prefix. Upstream marks every `-previewN` release as a

nit(non-blocking): Duplicated comment about the prefix and previews. I would move all the version-formatting comments here to avoid repeating yourself. And generally, a lot of (LLM) comments. I personally would trim them down a bit, but as you are maintaining the package, it is up to you.
