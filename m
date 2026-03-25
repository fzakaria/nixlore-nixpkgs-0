From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-helm: 3.19.1 -> 4.0.0
Date: Wed, 25 Mar 2026 07:28:18 +0000
Message-ID: <461007.rc2986319540@nixpkgs.nixlore.dev>
In-Reply-To: <461007.patch.f34ef5a650d4@nixpkgs.nixlore.dev>
References: <461007@nixpkgs.nixlore.dev> <461007.patch.f34ef5a650d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461007#discussion_r2986319540
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm/default.nix b/pkgs/applications/networking/cluster/helm/default.nix
> @@ -46,17 +53,18 @@ buildGoModule (finalAttrs: {
> [...]
> +    substituteInPlace pkg/cmd/version_test.go \
>        --replace "TestVersion" "SkipVersion"
>      # skipping plugin tests
> -    substituteInPlace cmd/helm/plugin_test.go \
> +    substituteInPlace pkg/cmd/plugin_test.go \
>        --replace "TestPluginDynamicCompletion" "SkipPluginDynamicCompletion" \
>        --replace "TestLoadPlugins" "SkipLoadPlugins"
>      substituteInPlace cmd/helm/helm_test.go \

`TestPluginExitCode` (next line) does not exist in Helm v4. The function was renamed to `TestCliPluginExitCode`, so this `substituteInPlace` will fail.

The next line should be:
```nix
      --replace "TestCliPluginExitCode" "SkipCliPluginExitCode"
```
