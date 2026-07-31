From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode-extensions.ms-python.vscode-python-envs: switch to platform specific binaries
Date: Fri, 31 Jul 2026 22:20:51 +0000
Message-ID: <527062.rc3693689830@nixpkgs.nixlore.dev>
In-Reply-To: <527062.patch.0b28b20a4196@nixpkgs.nixlore.dev>
References: <527062@nixpkgs.nixlore.dev> <527062.patch.0b28b20a4196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527062#discussion_r3693689830
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/ms-python.vscode-python-envs/default.nix b/pkgs/applications/editors/vscode/extensions/ms-python.vscode-python-envs/default.nix
> @@ -1,23 +1,56 @@
> [...]
> +      name = "vscode-python-envs";
> +      publisher = "ms-python";
> +      version = "1.36.0";
> +    }
> +    // sources.${stdenvNoCC.hostPlatform.system}
> +      or (throw "Unsupported system ${stdenvNoCC.hostPlatform.system}");
> +
> +  passthru.updateScript = vscode-extension-update-script { };

pls remove as described in https://github.com/NixOS/nixpkgs/pull/527062#issuecomment-5147722688
