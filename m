From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.icloud3: init at 3.7.7
Date: Fri, 06 Nov 2026 12:51:11 +0000
Message-ID: <582910.rc4492583553@nixpkgs.nixlore.dev>
In-Reply-To: <582910.patch.6ea1193febd1@nixpkgs.nixlore.dev>
References: <582910@nixpkgs.nixlore.dev> <582910.patch.6ea1193febd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582910#discussion_r4492583553
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/icloud3/package.nix b/pkgs/servers/home-assistant/custom-components/icloud3/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  # The config flow reads self.AppleAcct in its error path before the flow has
> +  # assigned it, so a failed Apple Account login crashes instead of reporting
> +  # the error.
> +  patches = [ ./apple-acct-error.patch ];
> +
> +  meta = {
> +    changelog = "https://github.com/gcobb321/icloud3/releases/tag/v${version}";

```suggestion
    changelog = "https://github.com/gcobb321/icloud3/releases/tag/${finalAttrs.src.tag}";
```
for that to work you need to convert this to the finalAttrs pattern
