From: "implr" <implr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.ecoflow_ble: init at 0.8.5
Date: Mon, 04 May 2026 17:44:01 +0000
Message-ID: <515950.rc3183371719@nixpkgs.nixlore.dev>
In-Reply-To: <515950.rc3178868089@nixpkgs.nixlore.dev>
References: <515950@nixpkgs.nixlore.dev> <515950.rc3178868089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515950#discussion_r3183371719
X-GitHub-Login: implr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/ecoflow_ble/package.nix b/pkgs/servers/home-assistant/custom-components/ecoflow_ble/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    tag = "v${version}";
> +    hash = "sha256-hqwsoG8BkB16zR5MX3NNltEQAZR0ZhVFNXSqDsvep+0=";
> +  };
> +
> +  dependencies = [
> +    bleak
> +    bleak-retry-connector
> +    ecdsa

I know, but that's what upstream uses. From a cursory look it's just used to run ECDH to establish an ephemeral session key with the local BLE device, which should be pretty low risk. \
Regardless, I'll try to propose a replacement upstream, but that might take time. Would this be acceptable in nixpkgs as-is in the meantime?
