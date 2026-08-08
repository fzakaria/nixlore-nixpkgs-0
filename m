From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/comfyui: add declarative custom node support; comfyui-custom-nodes.comfyui-crystools: init at 1.26.0
Date: Sat, 08 Aug 2026 17:59:35 +0000
Message-ID: <550095.rc3741259636@nixpkgs.nixlore.dev>
In-Reply-To: <550095.patch.053297ca6f8f@nixpkgs.nixlore.dev>
References: <550095@nixpkgs.nixlore.dev> <550095.patch.053297ca6f8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550095#discussion_r3741259636
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260808175935.WR4ZCcB7-QQu5Yevs6kVZO_VgSN3uQYg_uVvaHET4xo@z>

> diff --git a/nixos/tests/comfyui.nix b/nixos/tests/comfyui.nix
> @@ -0,0 +1,134 @@
> [...]
> +  # Fake model: local derivation via a file:// URL (must not fetchurl a real large model in CI).
> +  fakeModel = pkgs.runCommand "fake-model" { } ''
> +    mkdir -p $out
> +    echo "fake checkpoint" > $out/fake-checkpoint.safetensors
> +  '';
> +  fakeModelUrl = "file://${fakeModel}/fake-checkpoint.safetensors";
> +  fakeModelHash = builtins.convertHash {
> +    hash = "sha256:${builtins.hashFile "sha256" "${fakeModel}/fake-checkpoint.safetensors"}";

That is doing IFD which is forbidden.
