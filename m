From: "mara004" <mara004@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pdfium: init at 7749; pdfium-binaries: alias to pdfium; pdfium-binaries-v8: drop
Date: Thu, 07 May 2026 23:51:56 +0000
Message-ID: <513864.rc3205314528@nixpkgs.nixlore.dev>
In-Reply-To: <513864.patch.7c6f510ed3fa@nixpkgs.nixlore.dev>
References: <513864@nixpkgs.nixlore.dev> <513864.patch.7c6f510ed3fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513864#discussion_r3205314528
X-GitHub-Login: mara004
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdfium/package.nix b/pkgs/by-name/pd/pdfium/package.nix
> @@ -0,0 +1,707 @@
> [...]
> +
> +  disabledUnitTests = [
> +    # This checks for one exact compressed byte sequence, but PDFium here
> +    # intentionally uses the system zlib implementation.
> +    "FlateModule.Encode"
> +    # This observes retain/release churn through std::set lookup and differs
> +    # with the system standard library implementation used in nixpkgs.
> +    "RetainPtr.SetContains"

I can confirm this fails on our end too if system libc++ or gcc (or both) are used.
FWIW, it does not fail with clang and the vendored libc++.
