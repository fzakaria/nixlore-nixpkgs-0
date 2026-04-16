From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] bulwark: init at 1.9.0, nixos/bulwark: init, nixos/tests/bulwark: add bulwark test
Date: Thu, 16 Apr 2026 22:55:12 +0000
Message-ID: <504200.rc3096845265@nixpkgs.nixlore.dev>
In-Reply-To: <504200.patch.93db3aca12af@nixpkgs.nixlore.dev>
References: <504200@nixpkgs.nixlore.dev> <504200.patch.93db3aca12af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504200#discussion_r3096845265
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/bulwark.nix b/nixos/modules/services/web-apps/bulwark.nix
> @@ -0,0 +1,377 @@
> [...]
> +        message = ''
> +          <option>services.bulwark.jmap_server_url</option> needs to be set when <option>services.bulwark.allow_custom_jmap_endpoint</option> is `false`.
> +        '';
> +      }
> +      {
> +        assertion = cfg.settings_sync.enabled == false || cfg.session_secret_file != null;
> +        message = ''
> +          <option>services.bulwark.session_secret</option> needs to be set when <option>services.bulwark.settings_sync.enabled</option> is `true`.

That should be session_secret_file.
