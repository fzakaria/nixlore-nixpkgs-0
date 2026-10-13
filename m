From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.aiosonic: 0.31.1 -> 1.4.1, onecache: 0.8.1 -> 0.10.0
Date: Tue, 13 Oct 2026 15:50:00 +0000
Message-ID: <573620.rc4260869210@nixpkgs.nixlore.dev>
In-Reply-To: <573620.patch.a0ef27de768c@nixpkgs.nixlore.dev>
References: <573620@nixpkgs.nixlore.dev> <573620.patch.a0ef27de768c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573620#discussion_r4260869210
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiosonic/default.nix b/pkgs/development/python-modules/aiosonic/default.nix
> @@ -29,103 +27,151 @@ buildPythonPackage (finalAttrs: {
> [...]
>    disabledTests =
>      lib.optionals stdenv.hostPlatform.isLinux [
> -      # Tests require network access
> +      # getaddrinfo with AI_ADDRCONFIG fails for every host, even 127.0.0.1, when only
> +      # loopback is up, https://github.com/sonic182/aiosonic/issues/644
> +      "test_aclose_with_unread_stream_does_not_hang"
> +      "test_async_with_closes_only_its_own_connector"
> +      "test_auths_by_host"

Can we just ignore entire files instead of 100 single tests?
