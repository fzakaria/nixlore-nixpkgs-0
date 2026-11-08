From: "georgkrause" <georgkrause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tine-outliner: init at 0.9.2
Date: Sun, 08 Nov 2026 10:17:15 +0000
Message-ID: <581800.rc4505853163@nixpkgs.nixlore.dev>
In-Reply-To: <581800.rc4446408306@nixpkgs.nixlore.dev>
References: <581800@nixpkgs.nixlore.dev> <581800.rc4446408306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581800#discussion_r4505853163
X-GitHub-Login: georgkrause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tine-outliner/package.nix b/pkgs/by-name/ti/tine-outliner/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "tine-outliner";
> +  version = "0.8.4";
> +
> +  buildFeatures = [ "custom-protocol" ];
> +  doCheck = false;

I think I had this there because some test were flaky and I wanted to test the build anyway. I reported this and it is fixed now. In the past I also had a line disabling that specific test, so I am not sure why I placed the doCheck = false here. I guess it was a mistake. I am now going to try building with tests, I think its better not disabling them.
