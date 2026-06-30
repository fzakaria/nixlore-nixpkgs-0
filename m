From: "snifexx" <snifexx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hare: modified hook: added support for tools; hare-update: init at 0.26.0.0
Date: Tue, 30 Jun 2026 12:53:07 +0000
Message-ID: <536666.rc3498850066@nixpkgs.nixlore.dev>
In-Reply-To: <536666.rc3494674042@nixpkgs.nixlore.dev>
References: <536666@nixpkgs.nixlore.dev> <536666.rc3494674042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536666#discussion_r3498850066
X-GitHub-Login: snifexx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/hare-tools/hare-update/default.nix b/pkgs/development/tools/hare-tools/hare-update/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +      hare-update is a Hare add-on which assists in migrating a Hare codebases
> +      to a newer release of Hare by scanning your code, identifying areas
> +      impacted by breaking changes, and suggesting the appropriate fix.
> +    '';
> +    homepage = "https://git.sr.ht/~sircmpwn/hare-update";
> +    license = lib.licenses.eupl12;
> +    maintainers = with lib.maintainers; [ snifexx ];
> +    inherit (hareToolsHook.meta) platforms badPlatforms;

I can't seem to understand the "it also not true" in here. hare-update should be supported in the same platforms hare is. I though of it as a cascading platforms / badPlatforms propery: hare-update should be usable everywhere hareToolsHook is, and hareToolsHook everywhere hareHook is. Should I really explicitly declare the hare-update hosts? Could I at least use hare's?
