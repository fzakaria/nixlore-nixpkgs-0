From: "edude03" <edude03@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-helm: 3.19.1 -> 4.0.0
Date: Thu, 13 Nov 2025 18:49:49 +0000
Message-ID: <461007.rc2524569402@nixpkgs.nixlore.dev>
In-Reply-To: <461007.patch.f34ef5a650d4@nixpkgs.nixlore.dev>
References: <461007@nixpkgs.nixlore.dev> <461007.patch.f34ef5a650d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461007#discussion_r2524569402
X-GitHub-Login: edude03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm/default.nix b/pkgs/applications/networking/cluster/helm/default.nix
> @@ -46,17 +53,18 @@ buildGoModule (finalAttrs: {
> [...]
>        --replace "TestPluginDynamicCompletion" "SkipPluginDynamicCompletion" \
>        --replace "TestLoadPlugins" "SkipLoadPlugins"
>      substituteInPlace cmd/helm/helm_test.go \
>        --replace "TestPluginExitCode" "SkipPluginExitCode"
>    '';
>  
>    nativeBuildInputs = [ installShellFiles ];
> +  nativeCheckInputs = [ writableTmpDirAsHomeHook ];

Haven't seen that before, but makes sense
