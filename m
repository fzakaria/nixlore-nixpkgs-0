From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.bleak-retry-connector: fix build on Darwin
Date: Tue, 30 Dec 2025 23:39:35 +0000
Message-ID: <473993.rc2654314646@nixpkgs.nixlore.dev>
In-Reply-To: <473993.patch.7547c489b698@nixpkgs.nixlore.dev>
References: <473993@nixpkgs.nixlore.dev> <473993.patch.7547c489b698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473993#discussion_r2654314646
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/tests.nix b/pkgs/servers/home-assistant/tests.nix
> @@ -157,6 +158,10 @@ let
>    };
>  
>    extraDisabledTestPaths = {
> +    google_generative_ai_conversation = [
> +      # Later version of google-genai has different log output
> +      "tests/components/google_generative_ai_conversation/test_conversation.py::test_function_call"
> +    ];

This one looks fine on master right now.
