From: "LisaScheers" <LisaScheers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] freenet-core: init at 0.2.106, nixos/freenet-core: add service
Date: Sat, 08 Aug 2026 13:38:46 +0000
Message-ID: <545814.rc3740771043@nixpkgs.nixlore.dev>
In-Reply-To: <545814.rc3740238048@nixpkgs.nixlore.dev>
References: <545814@nixpkgs.nixlore.dev> <545814.rc3740238048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545814#discussion_r3740771043
X-GitHub-Login: LisaScheers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/freenet-core.nix b/nixos/modules/services/networking/freenet-core.nix
> @@ -0,0 +1,180 @@
> [...]
> +        RestrictAddressFamilies = [
> +          "AF_INET"
> +          "AF_INET6"
> +        ];
> +        RestrictNamespaces = true;
> +        RestrictRealtime = true;
> +        RestrictSUIDSGID = true;
> +        SystemCallArchitectures = "native";

Added `SystemCallFilter = [ "@system-service" ];` in adfb4cc7a907. I verified the resulting unit by running the full NixOS VM test on current master; the daemon starts and its web interface responds under the filter.

Drafted with assistance from an LLM (OpenAI Codex, GPT-5).
