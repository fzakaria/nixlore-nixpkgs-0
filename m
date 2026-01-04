From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.tempest: fix urllib3 compatibility
Date: Sun, 04 Jan 2026 05:25:57 +0000
Message-ID: <476751.rc2659396516@nixpkgs.nixlore.dev>
In-Reply-To: <476751.rc2659381490@nixpkgs.nixlore.dev>
References: <476751@nixpkgs.nixlore.dev> <476751.rc2659381490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476751#discussion_r2659396516
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tempest/default.nix b/pkgs/development/python-modules/tempest/default.nix
> @@ -84,10 +83,13 @@ buildPythonPackage rec {
>      chmod +x bin/*
> 
>      stestr --test-path tempest/tests run -e <(echo "
> -      tempest.tests.cmd.test_cleanup.TestTempestCleanup.test_load_json_resource_list
> -      tempest.tests.cmd.test_cleanup.TestTempestCleanup.test_load_json_saved_state
> -      tempest.tests.cmd.test_cleanup.TestTempestCleanup.test_take_action_got_exception
>        tempest.tests.lib.cli.test_execute.TestExecute.test_execute_with_prefix
> +      tempest.tests.lib.common.test_http.TestClosingHttp.test_request

See https://github.com/kubernetes-client/python/pull/2479 for a code example
