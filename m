From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.{langchain,langgraph}-*: updates and build fixes
Date: Thu, 20 Nov 2025 12:31:41 +0000
Message-ID: <461021.rc2545878632@nixpkgs.nixlore.dev>
In-Reply-To: <461021.patch.6a4665cac71d@nixpkgs.nixlore.dev>
References: <461021@nixpkgs.nixlore.dev> <461021.patch.6a4665cac71d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461021#discussion_r2545878632
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langchain-classic/default.nix b/pkgs/development/python-modules/langchain-classic/default.nix
> @@ -0,0 +1,113 @@
> [...]
> +
> +  disabledTests = [
> +    # AssertionError: Regex pattern did not match.
> +    # The error message differs slightly from the expected pattern.
> +    "test_incremental_fails_with_bad_source_ids"
> +    # Network access (web.example.com)
> +    "test_socket_disabled"
> +  ];


```suggestion
  disabledTests = [
    # AssertionError: Regex pattern did not match.
    # The error message differs slightly from the expected pattern.
    # Fixed with `langchain-core>=1.0.6`.
    "test_incremental_fails_with_bad_source_ids"
    # Network access (www.example.com)
    "test_socket_disabled"
  ];
```
