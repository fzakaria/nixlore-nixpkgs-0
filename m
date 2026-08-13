From: "JojOatXGME" <JojOatXGME@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Upgrade from NixOS 25.05 to NixOS 25.11+ breaks certificate from ACME module, preventing httpd from starting
Date: Thu, 13 Aug 2026 22:43:53 +0000
Message-ID: <552460.rc3779658061@nixpkgs.nixlore.dev>
In-Reply-To: <552460.patch.3dca03a8cbcb@nixpkgs.nixlore.dev>
References: <552460@nixpkgs.nixlore.dev> <552460.patch.3dca03a8cbcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552460#discussion_r3779658061
X-GitHub-Login: JojOatXGME
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/acme/webserver.nix b/nixos/tests/acme/webserver.nix
> @@ -239,5 +254,20 @@
> [...]
>                t.assertNotIn("Stopping Nginx Web Server...", output)
> -        '';
> +        ''
> +    + ''
> +
> +      # Kept last: shutting the CA down leaves acme-order-renew failed, which
> +      # would make the is-system-running checks in switch_to report degraded.
> +      with subtest("Self-signing on top of an already installed certificate without acme-success marker"):

**note ℹ️:** I don't really like how the implementation of this test hacks the environment (e.g. `acme.shutdown()`), but wasn't sure how to implement it instead. If there is interest in merging this PR, I can think a bit more about alternatives.

Also note that I did not have a KVM-enabled Nix environment at hand, which is why I have not yet verified if the test actually succeeds... :(
