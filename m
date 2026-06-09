From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] bulwark: init at 1.9.0, nixos/bulwark: init, nixos/tests/bulwark: add bulwark test
Date: Tue, 09 Jun 2026 22:52:55 +0000
Message-ID: <504200.rc3384342985@nixpkgs.nixlore.dev>
In-Reply-To: <504200.patch.93db3aca12af@nixpkgs.nixlore.dev>
References: <504200@nixpkgs.nixlore.dev> <504200.patch.93db3aca12af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504200#discussion_r3384342985
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/bulwark.nix b/nixos/tests/bulwark.nix
> @@ -0,0 +1,31 @@
> [...]
> +    machine.wait_for_open_port(3000)
> +
> +    expected_config = '{"appName":"Webmail","jmapServerUrl":"","oauthEnabled":false,"oauthOnly":false,"oauthClientId":"","oauthIssuerUrl":"","rememberMeEnabled":false,"settingsSyncEnabled":false,"stalwartFeaturesEnabled":true,"devMode":false,"faviconUrl":"/branding/Bulwark_Favicon.svg","appLogoLightUrl":"/branding/Bulwark_Logo_Color.svg","appLogoDarkUrl":"/branding/Bulwark_Logo_White.svg","loginLogoLightUrl":"/branding/Bulwark_Logo_Color.svg","loginLogoDarkUrl":"/branding/Bulwark_Logo_White.svg","loginCompanyName":"","loginImprintUrl":"","loginPrivacyPolicyUrl":"","loginWebsiteUrl":"","demoMode":false,"allowCustomJmapEndpoint":true,"autoSsoEnabled":false,"embeddedMode":false,"parentOrigin":""}'
> +
> +    config = machine.succeed("curl -f http://localhost:3000/api/config")
> +    assert config == expected_config, "The fetched config does not match"
> +
> +    expected_admin_policy = '{"restrictions":{},"features":{"pluginsEnabled":false,"pluginsUploadEnabled":true,"requirePluginApproval":true,"themesEnabled":true,"sidebarAppsEnabled":true,"userThemesEnabled":true,"settingsExportEnabled":true,"customKeywordsEnabled":true,"templatesEnabled":true,"calendarTasksEnabled":true,"smimeEnabled":true,"externalContentEnabled":true,"debugModeEnabled":true,"folderIconsEnabled":true,"hoverActionsConfigEnabled":true,"filesEnabled":true},"defaults":{},"themePolicy":{"disabledBuiltinThemes":[],"disabledThemes":[],"defaultThemeId":null},"forceEnabledPlugins":[],"approvedPlugins":[],"forceEnabledThemes":[]}'

same as above
