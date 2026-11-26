From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trafficserver10: init at 10.2.1
Date: Thu, 26 Nov 2026 15:00:14 +0000
Message-ID: <474177.rc4710117139@nixpkgs.nixlore.dev>
In-Reply-To: <474177.patch.d8160dd37f70@nixpkgs.nixlore.dev>
References: <474177@nixpkgs.nixlore.dev> <474177.patch.d8160dd37f70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474177#discussion_r4710117139
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trafficserver10/package.nix b/pkgs/by-name/tr/trafficserver10/package.nix
> @@ -0,0 +1,168 @@
> [...]
> +    # Verify traffic_via parses Via headers correctly
> +    output=$($out/bin/traffic_via '[uScMsEf p eC:t cCMp sF]')
> +    echo "$output" | grep -q "Via header is"
> +    echo "$output" | grep -q "Length is 22"
> +    echo "$output" | grep -q "cache miss"
> +
> +    runHook postInstallCheck
> +  '';

Opinionated: I don't think we should test this in here, but perhaps in a test ? (`passthru.smoke-test = runCommand ... ` ?)
