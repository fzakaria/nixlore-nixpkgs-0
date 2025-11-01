From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oink: update service options to pass secrets via file
Date: Sat, 01 Nov 2025 20:06:38 +0000
Message-ID: <457573.rc2483895404@nixpkgs.nixlore.dev>
In-Reply-To: <457573.patch.34870c39740f@nixpkgs.nixlore.dev>
References: <457573@nixpkgs.nixlore.dev> <457573.patch.34870c39740f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457573#discussion_r2483895404
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/oink.nix b/nixos/modules/services/networking/oink.nix
> @@ -80,11 +104,26 @@ in
> [...]
> +    assertions = [
> +      {
> +        assertion = cfg.settings.apiKey != "" || cfg.apiKeyFile != null;
> +        message = "services.oink: either apiKey or apiKeyFile must be set";
> +      }
> +      {
> +        assertion = cfg.settings.secretApiKey != "" || cfg.secretApiKeyFile != null;
> +        message = "services.oink: either secretApiKey or secretApiKeyFile must be set";

```suggestion
        message = "services.oink: either settings.secretApiKey or secretApiKeyFile must be set";
```
