From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/rancher: merge auto deploy and configuration tests
Date: Wed, 07 Jan 2026 20:36:52 +0000
Message-ID: <476577.rc2669999114@nixpkgs.nixlore.dev>
In-Reply-To: <476577.rc2669103267@nixpkgs.nixlore.dev>
References: <476577@nixpkgs.nixlore.dev> <476577.rc2669103267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476577#discussion_r2669999114
X-GitHub-Login: rorosen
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

Yeah, makes kind of sense, the reasoning is that `test` fails silently while `ls` prints an error. I know it doesn't matter too much since the testing driver prints what it's doing anyway, but can be confusing if you have weird delays or a lot of log output.
