From: "asiantuntija" <asiantuntija@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goose-cli, goose-desktop: 1.47.0 -> 1.49.0
Date: Tue, 08 Sep 2026 11:11:12 +0000
Message-ID: <560858.c5584227257@nixpkgs.nixlore.dev>
In-Reply-To: <560858@nixpkgs.nixlore.dev>
References: <560858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560858#issuecomment-5584227257
X-GitHub-Login: asiantuntija
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try building with these tests, the skips can potentially be removed as PRs linked to them have been upstreamed a while ago:

    # these race on process-global state (GOOSE_PATH_ROOT / GOOSE_SHELL env
    # vars, OnceLock caches) when the lib tests run in parallel
    # https://github.com/aaif-goose/goose/issues/11059
    "--skip=hooks::tests::matcher_filters_by_tool_name"
    "--skip=plugins::discovery::tests::enabled_in_config_keeps_plugin_without_modifying_config"

    # loopback_transport_does_not_use_environment_proxy sets HTTP_PROXY
    # process-wide; concurrent wiremock-based tests in the same binary pick it
    # up and fail with NetworkError. Remove once the fix lands upstream:
    # https://github.com/aaif-goose/goose/pull/11262
    "--skip=api_client::tests::loopback_transport_does_not_use_environment_proxy"
    "--skip=anthropic::tests::fetch_models_treats_invalid_json_as_endpoint_not_found"
    "--skip=anthropic::tests::fetch_models_treats_missing_data_field_as_request_failed"
    "--skip=anthropic::tests::fetch_supported_models_accepts_null_error"
    "--skip=anthropic::tests::fetch_supported_models_does_not_fall_back_on_missing_data"
    "--skip=anthropic::tests::fetch_supported_models_falls_back_on_invalid_payload"
    "--skip=anthropic::tests::fetch_supported_models_preserves_200_error_type"
    "--skip=anthropic::tests::fetch_supported_models_propagates_auth_error"
    "--skip=anthropic::tests::fetch_supported_models_propagates_auth_error_from_200_payload"
