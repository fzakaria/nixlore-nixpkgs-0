From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/rancher: merge auto deploy and configuration tests
Date: Wed, 07 Jan 2026 16:17:11 +0000
Message-ID: <476577.rc2669103116@nixpkgs.nixlore.dev>
In-Reply-To: <476577.patch.3b4472e73c9e@nixpkgs.nixlore.dev>
References: <476577@nixpkgs.nixlore.dev> <476577.patch.3b4472e73c9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476577#discussion_r2669103116
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/rancher/auto-deploy.nix b/nixos/tests/rancher/auto-deploy.nix
> @@ -98,36 +157,125 @@ in
> [...]
> +      with subtest("Timeout of advanced chart"):
> +        # select only the first item in advanced.yaml
> +        advancedManifest = json.loads(machine.succeed("yq -o json '.items[0]' /var/lib/rancher/${rancherDistro}/server/manifests/advanced.${manifestFormat}"))
> +        t.assertEqual(advancedManifest["spec"]["timeout"], "69s", "unexpected value for spec.timeout")
> +
> +      with subtest("Container image import"):
> +        # for some reason, RKE2 also uses /run/k3s
> +        machine.wait_until_succeeds("crictl -r /run/k3s/containerd/containerd.sock img | grep 'test\.local/test'")

Maybe we should also check if the airgap images are present here? Without them the test eventually times out in the next subtest instead, which could be confusing
