From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openlogi: init at 0.4.1
Date: Wed, 03 Jun 2026 16:42:48 +0000
Message-ID: <527640.rc3350318840@nixpkgs.nixlore.dev>
In-Reply-To: <527640.patch.f20b63984c2e@nixpkgs.nixlore.dev>
References: <527640@nixpkgs.nixlore.dev> <527640.patch.f20b63984c2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527640#discussion_r3350318840
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openlogi/package.nix b/pkgs/by-name/op/openlogi/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +  # Only the GUI crate; the openlogi CLI doesn't carry the gpui_platform feature.
> +  cargoBuildFlags = [ "--package=openlogi-gui" ];
> +
> +  # Compile Metal shaders at runtime — the proprietary metal compiler isn't in
> +  # the sandbox (the trick zed-editor uses to ship gpui on darwin).
> +  buildFeatures = [ "gpui_platform/runtime_shaders" ];
> +
> +  doCheck = false;

Is there a reason? If so, might be good to add a comment explaining.

Note : Your  other comment might logically explain why `doCheck = false`, but a comment on this line would be better for clarity
