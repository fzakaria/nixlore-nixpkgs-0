From: "ryota2357" <ryota2357@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babeldoc: init at 0.5.22
Date: Sun, 30 Nov 2025 09:07:04 +0000
Message-ID: <466475.rc2573526545@nixpkgs.nixlore.dev>
In-Reply-To: <466475.rc2573370615@nixpkgs.nixlore.dev>
References: <466475@nixpkgs.nixlore.dev> <466475.rc2573370615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466475#discussion_r2573526545
X-GitHub-Login: ryota2357
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/babeldoc/default.nix b/pkgs/development/python-modules/babeldoc/default.nix
> @@ -0,0 +1,121 @@
> [...]
> +  ]
> +  ++ httpx.optional-dependencies.socks
> +  ++ (with xsdata.optional-dependencies; cli ++ lxml ++ soap);
> +
> +  pythonImportsCheck = [ "babeldoc" ];
> +
> +  meta = {
> +    description = "Yet Another Document Translator";

Regarding the description, since the upstream README clearly defines this project as a library, "library" would be appropriate.

Additionally, the README states:
> This CLI is primarily intended for debugging purposes.

This suggests that its main function is likely to serve as the core engine for other applications (such as [pdf2zh](https://github.com/PDFMathTranslate-next/PDFMathTranslate-next) or [pdf2zh_next](https://github.com/PDFMathTranslate-next/PDFMathTranslate-next)).
