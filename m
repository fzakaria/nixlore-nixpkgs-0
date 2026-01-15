From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] luarenamer: init at 5.10.1; shoko: add plugin test
Date: Thu, 15 Jan 2026 11:04:41 +0000
Message-ID: <480095.rc2693946182@nixpkgs.nixlore.dev>
In-Reply-To: <480095.patch.38472e8c153b@nixpkgs.nixlore.dev>
References: <480095@nixpkgs.nixlore.dev> <480095.patch.38472e8c153b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480095#discussion_r2693946182
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shoko-webui/package.nix b/pkgs/by-name/sh/shoko-webui/package.nix
> @@ -11,13 +11,13 @@
> [...]
> +  version = "2.5.0";
>  
>    src = fetchFromGitHub {
>      owner = "ShokoAnime";
>      repo = "Shoko-WebUI";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-plXTAN3V0tcAe+uMs4XwYHO1UC9DCAxcMPVNKdFobcY=";
> +    hash = "sha256-P1Fs/LAd8740uyUY6Av0Bogm+XKRre+nPc5FusQKD7c=";

Sorry for the early approval, this seems to fail:

```console
error: builder for '/nix/store/czc7r6zgnl3fzn1gisl4937h3lgidvhb-source.drv' failed with exit code 1;
       last 22 log lines:
       > structuredAttrs is enabled
       >
       > trying https://github.com/ShokoAnime/Shoko-WebUI/archive/refs/tags/v2.5.0.tar.gz
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
       >   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
       > curl: (22) SSL certificate OpenSSL verify result: unable to get local issuer certificate (20)
       > Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.
       >   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
       >   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
```
