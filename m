From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] Migrate to stestrCheckHook
Date: Wed, 05 Aug 2026 13:43:21 +0000
Message-ID: <549305.rc3721066288@nixpkgs.nixlore.dev>
In-Reply-To: <549305.patch.47cf807150ed@nixpkgs.nixlore.dev>
References: <549305@nixpkgs.nixlore.dev> <549305.patch.47cf807150ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549305#discussion_r3721066288
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-jenkins/default.nix b/pkgs/development/python-modules/python-jenkins/default.nix
> @@ -49,17 +49,21 @@ buildPythonPackage rec {
> [...]
>      # non-conforming versions. See
>      # https://github.com/pypa/setuptools/issues/2497 for details.
> -    stestr run -E "tests.test_plugins.(PluginsTestScenarios.test_plugin_version_comparison|PluginsTestScenarios.test_plugin_version_object_comparison|PluginsTest.test_plugin_equal|PluginsTest.test_plugin_not_equal)"
> -  '';
> +    "tests.test_plugins.PluginsTestScenarios.test_plugin_version_comparison"
> +    "tests.test_plugins.PluginsTestScenarios.test_plugin_version_object_comparison"
> +    "tests.test_plugins.PluginsTest.test_plugin_equal"
> +    "tests.test_plugins.PluginsTest.test_plugin_not_equal"

same as ironicclient
