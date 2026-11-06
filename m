From: "skowalak" <skowalak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-paperless-exporter: init at 0.0.10
Date: Fri, 06 Nov 2026 14:23:58 +0000
Message-ID: <582477.rc4493425589@nixpkgs.nixlore.dev>
In-Reply-To: <582477.patch.2b1a5578ea67@nixpkgs.nixlore.dev>
References: <582477@nixpkgs.nixlore.dev> <582477.patch.2b1a5578ea67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582477#discussion_r4493425589
X-GitHub-Login: skowalak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus-paperless-exporter/package.nix b/pkgs/by-name/pr/prometheus-paperless-exporter/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Prometheus exporter for Paperless-ngx";
> +    homepage = "https://github.com/hansmi/prometheus-paperless-exporter";
> +    changelog = "https://github.com/hansmi/prometheus-paperless-exporter/releases/tag/v${finalAttrs.version}";

you might want to change this into .../releases/tag/${finalAttrs.src.tag}. Meta is evaluated lazily so this won't break during overriding.
