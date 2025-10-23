From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iio-niri: init at 1.2.1
Date: Thu, 23 Oct 2025 05:28:28 +0000
Message-ID: <454551.rc2453959055@nixpkgs.nixlore.dev>
In-Reply-To: <454551.patch.207f23bf08f0@nixpkgs.nixlore.dev>
References: <454551@nixpkgs.nixlore.dev> <454551.patch.207f23bf08f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454551#discussion_r2453959055
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/iio-niri.nix b/nixos/modules/programs/iio-niri.nix
> @@ -0,0 +1,58 @@
> [...]
> +      description = "IIO-Niri";
> +      wantedBy = [ cfg.niriUnit ];
> +      bindsTo = [ cfg.niriUnit ];
> +      partOf = [ cfg.niriUnit ];
> +      after = [ cfg.niriUnit ];
> +      serviceConfig = {
> +        Type = "simple";
> +        ExecStart = "${getExe cfg.package} ${concatStringsSep " " cfg.extraArgs}";

```suggestion
        ExecStart = "${getExe cfg.package} ${escapeShellArgs cfg.extraArgs}";
```
