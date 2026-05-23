From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.local_openai: init at 1.6.0
Date: Sat, 23 May 2026 13:06:10 +0000
Message-ID: <523320.rc3292813715@nixpkgs.nixlore.dev>
In-Reply-To: <523320.patch.227390cd4794@nixpkgs.nixlore.dev>
References: <523320@nixpkgs.nixlore.dev> <523320.patch.227390cd4794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523320#discussion_r3292813715
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/local_openai/package.nix b/pkgs/servers/home-assistant/custom-components/local_openai/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  };
> +
> +  dependencies = [
> +    openai
> +    demoji
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };

This is already inherited from `buildPythonPackage`, the parent of `buildHomeAssistantComponent`.

Check with the repl in the repo root after removing this line:

```
❯ nix repl
Lix 2.96.0-dev-pre20260518-dev_b118785
Type :? for help.
nix-repl> :l
Added 27120 variables.

nix-repl> home-assistant-custom-components.local_openai.updateScript
[ "/nix/store/qjxazvs9gym5pw1mwwd3q6fwk2qak9nx-nix-update-1.15.0/bin/nix-update" ]
```
