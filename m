From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oathkeeper: run upstream test suite
Date: Sun, 28 Jun 2026 21:21:19 +0000
Message-ID: <502030.rc3488553969@nixpkgs.nixlore.dev>
In-Reply-To: <502030.rc3488173549@nixpkgs.nixlore.dev>
References: <502030@nixpkgs.nixlore.dev> <502030.rc3488173549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502030#discussion_r3488553969
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oa/oathkeeper/package.nix b/pkgs/by-name/oa/oathkeeper/package.nix
> @@ -1,49 +1,112 @@
> [...]
> +        #         --- FAIL: TestClientCredentialsCache/method=tokenToCache/case=cache_value (0.01s)
> +        #             authenticator_oauth2_client_credentials_cache_test.go:62:
> +        #                     Error:          Expected value not to be nil.
> +        #         --- FAIL: TestClientCredentialsCache/method=tokenToCache/case=cached_invalid_json_value_should_not_working (0.01s)
> +        #             authenticator_oauth2_client_credentials_cache_test.go:77:
> +        #                     Error:          Expected nil, but got: &oauth2.Token{AccessToken:"some-token", TokenType:"Bearer", RefreshToken:"", Expiry:time.Date(2026, time.June, 24, 22, 41, 47, 887223251, time.UTC), ExpiresIn:0, raw:interface {}(nil), expiryDelta:0}
> +        "TestClientCredentialsCache"
> +        #     --- FAIL: TestHandler/case=create_a_new_rule (0.00s)

Likely due to shared cache object in this set of tests. There's a race condition causing this test to consume token value from another test running in parallel.

https://github.com/ory/oathkeeper/blob/v26.2.0/pipeline/authn/authenticator_oauth2_client_credentials_cache_test.go#L71

https://github.com/ory/oathkeeper/blob/v26.2.0/pipeline/authn/authenticator_oauth2_client_credentials_cache_test.go#L82
