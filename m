From: "implr" <implr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.ecoflow_ble: init at 0.8.5
Date: Mon, 04 May 2026 18:39:32 +0000
Message-ID: <515950.rc3183689968@nixpkgs.nixlore.dev>
In-Reply-To: <515950.rc3178868089@nixpkgs.nixlore.dev>
References: <515950@nixpkgs.nixlore.dev> <515950.rc3178868089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515950#discussion_r3183689968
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

After some research, this isn't really fixable upstream. None of the 'proper' python crypto libraries implement SECP160r1 (it's a small, insecure curve), which is what the device firmware uses. Any replacement would be no more secure than `ecdsa`.
