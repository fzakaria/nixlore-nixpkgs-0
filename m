From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.slack-sdk: disable tests that require network access
Date: Fri, 07 Nov 2025 17:29:21 +0000
Message-ID: <458917.rc2504715040@nixpkgs.nixlore.dev>
In-Reply-To: <458917.patch.83ad49b7a587@nixpkgs.nixlore.dev>
References: <458917@nixpkgs.nixlore.dev> <458917.patch.83ad49b7a587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458917#discussion_r2504715040
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/slack-sdk/default.nix b/pkgs/development/python-modules/slack-sdk/default.nix
> @@ -54,6 +53,14 @@ buildPythonPackage rec {
> [...]
>      "test_send_message_while_disconnection"
> +    # [Errno 61] Connection refused
> +    "TestWebClient_HttpRetry"
> +    # ConnectionResetError: [Errno 54] Connection reset by peer
> +    "test_issue_690_oauth_access"
> +    "test_issue_690_oauth_v2_access"
> +    "test_error_response"
> +    # Assertion Error: unexpectedly None (while accessing instance of slack store)

```suggestion
    # Requires network access: [Errno 111] Connection refused
    "test_send_message_while_disconnection"
    "TestWebClient_HttpRetry"
    "test_issue_690_oauth_access"
    "test_issue_690_oauth_v2_access"
    "test_error_response"
```
Those are all variants of there is no internet connection.
