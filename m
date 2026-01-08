From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/rancher: merge auto deploy and configuration tests
Date: Thu, 08 Jan 2026 17:29:33 +0000
Message-ID: <476577.rc2673245208@nixpkgs.nixlore.dev>
In-Reply-To: <476577.rc2669103267@nixpkgs.nixlore.dev>
References: <476577@nixpkgs.nixlore.dev> <476577.rc2669103267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476577#discussion_r2673245208
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/rancher/auto-deploy.nix b/nixos/tests/rancher/auto-deploy.nix
> @@ -98,36 +157,125 @@ in
> [...]
> -
> -      # check if resources of manifests got created
> -      machine.wait_until_succeeds("kubectl get ns foo")
> -      machine.wait_until_succeeds("kubectl wait --for=condition=complete job/hello")
> -      machine.fail("kubectl get ns absent")
> +
> +      with subtest("Generation of manifest files"):
> +        machine.fail("ls /var/lib/rancher/${rancherDistro}/server/manifests/absent.${manifestFormat}")

Doesn't the test driver also print the specific command that failed at the end if something goes wrong? Either way the difference is small enough to not really matter, so feel free to leave in `ls` if you prefer that
