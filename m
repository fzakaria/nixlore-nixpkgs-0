From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Wed, 28 Jan 2026 13:10:03 +0000
Message-ID: <478109.rc2736566193@nixpkgs.nixlore.dev>
In-Reply-To: <478109.rc2720782908@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.rc2720782908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2736566193
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/run.nix b/nixos/lib/testing/run.nix
> @@ -96,6 +97,8 @@ in
>          requiredSystemFeatures = [
>            "nixos-test"
>          ]
> +        # Containers use systemd-nspawn, which requires pid 0 inside of the sandbox.
> +        ++ lib.optional (builtins.length (lib.attrNames containers) > 0) "uid-range"

Dead code in tests would be bad, but the test framework isn't just test code; it's its own thing with a public interface, documented instructions for external usage, etc.
So what to *support* here is up to the test framework maintainers.
What to *use* for testing NixOS in this repo obviously needs to be compatible with Hydra.
