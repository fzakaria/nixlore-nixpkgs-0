From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kotlin-lsp: init at 0.253.10629
Date: Wed, 17 Dec 2025 18:16:50 +0000
Message-ID: <435169.rc2628119433@nixpkgs.nixlore.dev>
In-Reply-To: <435169.rc2622186167@nixpkgs.nixlore.dev>
References: <435169@nixpkgs.nixlore.dev> <435169.rc2622186167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435169#discussion_r2628119433
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/kotlin-lsp/package.nix b/pkgs/by-name/ko/kotlin-lsp/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  '';
> +
> +  nativeBuildInputs = [
> +    makeWrapper
> +  ];
> +
> +  postFixup = ''
> +    wrapProgram "$out/bin/kotlin-lsp" --set JAVA_HOME ${openjdk} --prefix PATH : ${

Looking at the [launcher in the latest release](https://github.com/Kotlin/kotlin-lsp/blob/main/scripts/kotlin-lsp.sh), it insists on running on the bundled JRE, so this does not seem to be necessary (any more?).
