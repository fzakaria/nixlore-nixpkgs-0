From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kotlin-lsp: init at 0.253.10629
Date: Tue, 16 Dec 2025 07:51:03 +0000
Message-ID: <435169.rc2622181815@nixpkgs.nixlore.dev>
In-Reply-To: <435169.patch.8713d58358e2@nixpkgs.nixlore.dev>
References: <435169@nixpkgs.nixlore.dev> <435169.patch.8713d58358e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435169#discussion_r2622181815
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/kotlin-lsp/package.nix b/pkgs/by-name/ko/kotlin-lsp/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  meta = {
> +    description = "LSP implementation for Kotlin code completion, linting";
> +    maintainers = with lib.maintainers; [ p-louis ];
> +    homepage = "https://github.com/Kotlin/kotlin-lsp";
> +    changelog = "https://github.com/Kotlin/kotlin-lsp/blob/kotlin-lsp/v${version}/RELEASES.md";
> +    license = lib.licenses.asl20;
> +    platforms = lib.platforms.unix;

This seems a bit too broad, considering the package is based on the [binary releases](https://github.com/Kotlin/kotlin-lsp/releases), which are only for Linux, macOS and Windows.

```suggestion
    platforms = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];
```
