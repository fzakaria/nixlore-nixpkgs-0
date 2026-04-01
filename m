From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] k3s: update packages
Date: Wed, 01 Apr 2026 10:40:12 +0000
Message-ID: <505249.rc3021257484@nixpkgs.nixlore.dev>
In-Reply-To: <505249@nixpkgs.nixlore.dev>
References: <505249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505249#discussion_r3021257484
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/rancher/multi-node.nix b/nixos/tests/rancher/multi-node.nix
> @@ -224,7 +224,8 @@ in
>  
>        # Now create a pod on each node via a daemonset and verify they can talk to each other.
>        server.succeed("kubectl apply -f ${networkTestDaemonset}")
> -      server.wait_until_succeeds(f'[ "$(kubectl get ds test -o json | jq .status.numberReady)" -eq {len(machines)} ]')
> +      # server.wait_until_succeeds(f'[ "$(kubectl get ds test -o json | jq .status.numberReady)" -eq {len(machines)} ]')
> +      server.wait_until_succeeds("kubectl rollout status daemonset test")

Leftover from fixing #505225?
